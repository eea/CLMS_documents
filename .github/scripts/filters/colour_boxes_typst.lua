-- PDF (Typst) styling for classed divs/spans. The typst writer drops classes,
-- so these only had styling in HTML (_meta/theme/styles.css):
--   .yellow-box / .grey-box / .blue-box (authoring templates' instruction
--   boxes): divs become a filled block, spans a highlight;
--   .tbl-caption: the table caption, 9pt caption-blue like figure captions
--   (typst-template.typ caption-blue), so the .qmd needs no raw typst.
-- Colours match styles.css.

local tbl_caption_style = '#set text(size: 9pt, fill: rgb("#3E6893"))'

local fills = {
  ["yellow-box"] = "#fffe9c",
  ["grey-box"] = "#cfd2d3",
  ["blue-box"] = "#abdeea",
}

local function fill_of(el)
  for _, c in ipairs(el.classes) do
    if fills[c] then return fills[c] end
  end
end

function Div(el)
  if el.classes:includes("tbl-caption") then
    local out = pandoc.Blocks{ pandoc.RawBlock("typst", "#block[\n" .. tbl_caption_style) }
    out:extend(el.content)
    out:insert(pandoc.RawBlock("typst", "]"))
    return out
  end
  local fill = fill_of(el)
  if not fill then return nil end
  local out = pandoc.Blocks{ pandoc.RawBlock("typst",
    '#block(fill: rgb("' .. fill .. '"), inset: 6pt, width: 100%)[') }
  out:extend(el.content)
  out:insert(pandoc.RawBlock("typst", "]"))
  return out
end

function Span(el)
  local fill = fill_of(el)
  if not fill then return nil end
  local out = pandoc.Inlines{ pandoc.RawInline("typst",
    '#highlight(fill: rgb("' .. fill .. '"))[') }
  out:extend(el.content)
  out:insert(pandoc.RawInline("typst", "]"))
  return out
end
