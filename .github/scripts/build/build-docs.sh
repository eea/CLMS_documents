#!/bin/bash
set -e

# Patterns to filter out from Quarto output
QUARTO_NOISE=(
  -e "Unknown meta key .* specified in a metadata Shortcode"
  -e "^Output created:"
)

quarto_render() {
  # Drop noise lines from the output, but key failure on quarto's exit
  # (PIPESTATUS[0]), not grep's. grep returns 1 when it filters everything out,
  # which isn't a render failure - the `|| true` keeps set -e off our back.
  quarto render "$@" 2>&1 | grep --line-buffered -v "${QUARTO_NOISE[@]}" || true
  local status=${PIPESTATUS[0]}
  if [ "$status" -ne 0 ]; then
    echo "ERROR: quarto render failed (exit $status): quarto render $*" >&2
    return "$status"
  fi
}

# Step timing: each step() prints how long the previous one took, so the slow
# phase stands out in the CI log.
_BUILD_START=$(date +%s); _STEP_PREV=$_BUILD_START; _STEP_NAME=""
step() {
  local now; now=$(date +%s)
  if [ -n "$_STEP_NAME" ]; then
    printf '    -> %s took %ds\n' "$_STEP_NAME" "$((now - _STEP_PREV))"
  fi
  echo "$*"
  _STEP_PREV=$now; _STEP_NAME="$*"
}

# Snapshot the pristine source before the build mutates it, so a local build is
# easy to undo. After testing, restore your working tree with:
#   rm -rf DOCS origin_DOCS && mv source_DOCS DOCS
rm -rf source_DOCS && cp -rp DOCS source_DOCS

# BUILD_ONLY=<substring>: prune the build copy to the matching .qmd(s) so the
# full workflow runs end-to-end on one document. Source stays in source_DOCS.
# url_mapping.json is restored on exit - a one-doc run would prune every other
# doc's entry as "missing".
if [ -n "$BUILD_ONLY" ]; then
  # Absolute paths: the script cd's into DOCS/ before the trap fires.
  _UM="$PWD/url_mapping.json"
  cp "$_UM" "$_UM.bkp" 2>/dev/null || true
  trap 'mv -f "$_UM.bkp" "$_UM" 2>/dev/null || true' EXIT
  find DOCS -name '*.qmd' ! -path "*$BUILD_ONLY*" -delete
  n=$(find DOCS -name '*.qmd' | wc -l)
  [ "$n" -gt 0 ] || { echo "ERROR: BUILD_ONLY=$BUILD_ONLY matched no .qmd" >&2; exit 1; }
  find DOCS -mindepth 1 -type d -empty -delete
  echo "BUILD_ONLY=$BUILD_ONLY -> building $n document(s)"
fi

# Apply cached intros/keywords before the rename - the cache is keyed by original path.
echo "Injecting cached intros & keywords (no API)..."
python3 .github/scripts/build/apply_cached_intros.py DOCS

step "[1/6] Copying DOCS to origin_DOCS..."
mv DOCS origin_DOCS

step "[2/6] Updating URL mappings and grouping documents by category..."
python3 .github/scripts/build/update_url_mappings.py &
python3 .github/scripts/build/group_docs_by_category.py &
wait

# Restore Quarto render cache into the freshly created DOCS/ directory
if [[ -d ../.quarto-cache ]]; then
  echo "\t Restoring Quarto render cache..."
  cp -r ../.quarto-cache DOCS/.quarto
fi

# Change to DOCS directory as it'll be the root of rendered content
cd DOCS

# Copy quarto configuration and meta files from _meta to DOCS
cp ../_meta/_quarto*.yml .
cp -r ../_meta .

# Link assets to origin_DOCS as these files need to be served from rendered content
ln -s ../assets assets

# Clean the build copy's YAML frontmatter (origin_DOCS/ is untouched).
echo "Stripping unknown frontmatter fields..."
python3 ../.github/scripts/build/strip_unknown_frontmatter.py .

# Fill the version field on every doc. Bumps only happen on main/test - here we
# just write the current tracked version, or {major}.0.0 from the _vN.qmd name.
echo "Filling version fields..."
python3 ../.github/scripts/build/fill_version.py .

# Balance table column widths from cell content. Converts simple grid/multiline
# tables to pipe form. Merges, lists and images are left alone.
echo "Balancing table column widths..."
python3 ../.github/scripts/qmd-tools/fix_table_colwidths.py .

# Promote bare "Table N:"/"Figure N:" captions (left as plain text by the
# converters) into .tbl-caption divs / image alt text, so they render as styled
# captions instead of body text. Runs after the grid->pipe conversion above so a
# caption next to a (now pipe) table is recognised. Build-copy only; idempotent.
echo "Promoting bare table/figure captions..."
python3 ../.github/scripts/qmd-tools/promote_bare_captions.py .

# Bake image descriptions into the qmd source now, so the render doesn't re-hash
# every image once per format (see the script). This was a Lua filter.
echo "Baking image descriptions into qmd source..."
python3 ../.github/scripts/build/inject_image_descriptions.py .

# Re-encode media as JPEG for the rendered outputs. Build copy only - DOCS/ in
# git and origin_DOCS/ here keep the lossless originals; only what ships to
# gh-pages is compressed. Must run AFTER the image descriptions above (they are
# keyed by image md5, so re-encoding first would miss every lookup) and before
# the realign below. ~0.03s an image, so there is nothing worth caching.
echo "Compressing media for rendered output..."
python3 ../.github/scripts/build/compress_media.py . -q 92

# Re-pad grid-table rows that the rewrites above (media-dir rename, fig-alt)
# pushed off their column borders - Pandoc mis-parses those and Typst fails
# with "unexpected comma". Must stay the last qmd rewrite before render.
echo "Realigning grid tables..."
python3 ../.github/scripts/qmd-tools/realign_grid_tables.py .

# Render with the no-headers config. The with-headers variant is still on
# disk but nothing activates it anymore.
cp _quarto-no-headers.yml _quarto.yml

step "[3/6] Rendering all documents (HTML + Typst PDF + gfm) in one pass..."
# # Temporary move out of docs before render to avoid Jupyter engine selections crashes
# echo "	 [BUILD BYPASS] Temporarily moving Ice products out of the build context..."
# mv products/products_Algorithm_theoretical_basis_document_-_High_Resolution_Ice_products_Europe.qmd ../origin_DOCS/
quarto_render --no-clean
# echo "	 [BUILD BYPASS] Restoring Ice products..."
# mv ../origin_DOCS/products_Algorithm_theoretical_basis_document_-_High_Resolution_Ice_products_Europe.qmd products/

# Word shows the template footer's cached TITLE result ("Title"); write each
# doc's real title into it.
python3 ../.github/scripts/build/fill_docx_title_field.py --dir _site

# Back up sitemap.xml and llms.txt - the index.qmd renders below regenerate
# them, and we want to keep the values from this first render.
sleep 5
mv _site/sitemap.xml _site/sitemap.xml.bkp
mv _site/llms.txt _site/llms.txt.bkp

step "[4/6] Generating index.qmd files for all DOCS/* folders..."
python3 ../.github/scripts/build/generate_index_all.py

step "[5/6] Rendering index.qmd files..."
mv _quarto.yml _quarto_not_used.yml
mv _quarto-index.yml _quarto.yml
# Serial (-P1): parallel renders raced on shared _site files (sitemap/search/
# listings) and intermittently failed the whole build with xargs exit 123.
find ./ -type f -name index.qmd -print0 | \
  xargs -0 -P1 -I{} \
  bash -c 'quarto render "$1" --profile index --to html --no-clean --quiet 2>&1 | grep -v -e "Unknown meta key .* specified in a metadata Shortcode" -e "^Output created:"; exit ${PIPESTATUS[0]}' _ {}
mv _quarto.yml _quarto-index.yml
cp _quarto_not_used.yml _quarto.yml && rm _quarto_not_used.yml

# Revert the sitemap and llms.txt to the originals captured before index renders
cp _site/sitemap.xml.bkp _site/sitemap.xml
rm -f _site/sitemap.xml.bkp
mv _site/llms.txt.bkp _site/llms.txt

# Drop .llms.md for llms-off types (dashboard), before the llm sitemap so it
# falls back to the HTML URL.
python3 ../.github/scripts/build/strip_llms_sidecars.py . _site

# Remove non-browsable links from sitemap.xml and llms.txt
python3 ../.github/scripts/build/remove_non_browsable.py _site/sitemap.xml
python3 ../.github/scripts/build/remove_non_browsable.py --format llms _site/llms.txt

# Generate the LLM-oriented sitemap (loc entries point to *.llms.md companions)
python3 ../.github/scripts/build/generate_llm_sitemap.py _site/sitemap.xml _site/sitemap-llm.xml

# Advertise the LLM sitemap in robots.txt (Quarto-generated file only lists sitemap.xml)
echo "Sitemap: https://library.land.copernicus.eu/sitemap-llm.xml" >> _site/robots.txt

step "[6/6] Cleaning up intermediate files..."
find _site -type f -name '*.qmd' -delete
# Strip intermediate Typst sources left next to the PDFs (no keep-typ in prod).
find _site -type f -name '*.typ' -delete

cp ../404.html _site/404.html
cp ../redirect_map.json _site/redirect_map.json
cp ../url_mapping.json _site/url_mapping.json

step "✅ Docs built successfully"
