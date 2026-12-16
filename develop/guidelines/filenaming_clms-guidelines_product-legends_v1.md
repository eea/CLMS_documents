# CLMS Product Legend Guidelines

2026-07-31

- [<span class="toc-section-number">1</span>
  Introduction](#introduction)
- [<span class="toc-section-number">2</span> GitHub repository
  requirement](#github-repository-requirement)
  - [<span class="toc-section-number">2.1</span> General folder
    structure in the
    repository](#general-folder-structure-in-the-repository)
- [<span class="toc-section-number">3</span> Folder naming
  requirements](#folder-naming-requirements)
- [<span class="toc-section-number">4</span> Legend filename
  requirements](#legend-filename-requirements)
  - [<span class="toc-section-number">4.1</span> General
    structure](#general-structure)
  - [<span class="toc-section-number">4.2</span> Filename
    components](#filename-components)
- [<span class="toc-section-number">5</span> Required legend
  formats](#required-legend-formats)
  - [<span class="toc-section-number">5.1</span> Mandatory
    formats](#mandatory-formats)
  - [<span class="toc-section-number">5.2</span> Same basename for all
    extensions](#same-basename-for-all-extensions)
- [<span class="toc-section-number">6</span> Filename
  components](#filename-components-1)
  - [<span class="toc-section-number">6.1</span>
    DatasetAlias](#datasetalias)
  - [<span class="toc-section-number">6.2</span> Coverage](#coverage)
  - [<span class="toc-section-number">6.3</span> Coordinate reference
    system](#coordinate-reference-system)
  - [<span class="toc-section-number">6.4</span> Resolution or
    scale](#resolution-or-scale)
  - [<span class="toc-section-number">6.5</span> Temporal
    frequency](#temporal-frequency)
  - [<span class="toc-section-number">6.6</span> Legend
    version](#legend-version)
  - [<span class="toc-section-number">6.7</span> Optional
    variant](#optional-variant)
  - [<span class="toc-section-number">6.8</span> Optional reference
    year](#optional-reference-year)
- [<span class="toc-section-number">7</span> Separators and writing
  rules](#separators-and-writing-rules)
- [<span class="toc-section-number">8</span> Multiple
  resolutions](#multiple-resolutions)
- [<span class="toc-section-number">9</span> Examples by product
  family](#examples-by-product-family)
  - [<span class="toc-section-number">9.1</span> VLCC](#vlcc)
  - [<span class="toc-section-number">9.2</span> WSI](#wsi)
  - [<span class="toc-section-number">9.3</span> Urban
    Atlas](#urban-atlas)
- [<span class="toc-section-number">10</span> Information that should
  not be included](#information-that-should-not-be-included)
- [<span class="toc-section-number">11</span> Recommended process for a
  new legend](#recommended-process-for-a-new-legend)
- [<span class="toc-section-number">12</span> Final
  checklist](#final-checklist)

## Introduction

This guide sets out how CLMS legend files are named, organised and
stored. It applies to the European CLMS components. It covers legends
that are being standardised, new legend files, and legends prepared for
publication or reuse.

One rule governs the rest: the folder is named with the OData
`datasetAlias` alone — the same identifier as the STAC `collection ID` —
and the filename carries the additional information needed to identify
the legend it belongs to — coverage, resolution, frequency, version, and
the optional variant and reference year.

## GitHub repository requirement

### General folder structure in the repository

All final legend folders and files must be placed in the `colourmaps`
directory of the Copernicus Land GitHub repository: <a
href="https://github.com/copernicus-land/colourmaps-legends/tree/main/colourmaps"
target="_blank">Copernicus Land colourmaps-legends repository</a>

The expected repository structure is:

`colourmaps/clms_vlcc_tree-cover-density/clms_vlcc_tree-cover-density_europe_R10m_yearly_v1.sld`

The folder is the `datasetAlias` alone -
`clms_vlcc_tree-cover-density` - and the file carries the full legend
name, `clms_vlcc_tree-cover-density_europe_R10m_yearly_v1.sld`.

The local folder structure should follow the same structure that will be
used in the GitHub repository.

## Folder naming requirements

The folder is named with the OData `datasetAlias` and nothing else: no
resolution, year, temporal frequency, CRS, legend version, variant or
file format - those belong in the legend filename.

For example, `clms_vlcc_tree-cover-density` - not `tree-cover-density`,
`clms_tree-cover-density` or `clms_vlcc_tree-cover-density_R10m_2024`.

## Legend filename requirements

Legend filenames follow the <a
href="https://library.land.copernicus.eu/guidelines/filenaming_clms-filenaming_design-principles_v1.html"
target="_blank"><em>CLMS Product Filenaming - Design Principles</em></a>
for every field they share with a product filename. Where this document
departs from them - the lowercase `datasetAlias` in place of the `CLMS_`
programme prefix and the uppercase character set, coverage, CRS,
temporal frequency, legend version, variant, and reference year - it is
stated on that component below.

### General structure

The general legend filename structure is:

`<datasetAlias>_<coverage>[_<crs>]_<resolution-or-scale>_<frequency>_<version>[_<variant>][_<year>].<extension>`

Not every component is required for every product. Optional components
are shown in square brackets, with the separating underscore inside the
brackets - `[_<crs>]`, `[_<variant>]`, `[_<year>]` - so omitting one
leaves no double underscore.

The usual minimum structure is:

`<datasetAlias>_<coverage>_<resolution-or-scale>_<frequency>_<version>.<extension>`

For example:

`clms_vlcc_tree-cover-density_europe_R10m_yearly_v1.sld`

When an optional component is not required, it must be omitted
completely. Do not leave an empty position or add an additional
underscore.

### Filename components

<div class="tbl-caption">

Table 1: Legend filename components, order and requirements

</div>

| **Order** | **Component** | **Requirement** | **Example** |
|----|----|----|----|
| 1 | `datasetAlias` | Required | `clms_vlcc_tree-cover-density` |
| 2 | Coverage | Required | `europe` |
| 3 | CRS | Optional; include only when needed to distinguish the legend | `utm`, `laea` |
| 4 | Resolution or scale | Required | `R10m`, `R20m`, `R60m`, `R100m`, `V025ha` |
| 5 | Temporal frequency | Required | `daily`, `yearly`, `3yearly` |
| 6 | Legend version | Required | `v1`, `v2` |
| 7 | Variant | Optional; include only when more than one legend applies to the same dataset | `qflag`, `wsm`, `icd-qa` |
| 8 | Reference year | Optional; include only when the legend content depends on the year | `2018`, `2021`, `2024` |
| 9 | File extension | Required | `.sld`, `.qml`, `.lyrx`; `.clr` and `.txt` for raster products |

## Required legend formats

### Mandatory formats

The required legend formats are:

- `.sld` - OGC Styled Layer Descriptor (SLD), the primary legend format;
  see the
  <a href="https://www.ogc.org/standards/sld/" target="_blank">OGC SLD
  standard</a>
- `.qml` - QGIS layer style (QML); see the <a
  href="https://docs.qgis.org/latest/en/docs/training_manual/basic_map/symbology.html"
  target="_blank">QGIS training manual</a>
- `.lyrx` - Esri ArcGIS Pro layer file (LYRX)
- `.clr` - GDAL colour table; see the
  <a href="https://gdal.org/en/stable/programs/gdaldem.html#color-relief"
  target="_blank">GDAL colour configuration file</a> - raster products
  only
- `.txt` - QGIS colour map export, the format QGIS writes with <a
  href="https://docs.qgis.org/latest/en/docs/user_manual/working_with_raster/raster_properties.html#paletted-unique-values"
  target="_blank">Export Color Map to File</a> - raster products only

The SLD is the primary legend format. Every other format of the same
legend carries the same classes, values and colours: the files of one
legend are one style expressed in several formats, so a disagreement
between them cannot arise. A legend set should be considered complete
only when all mandatory formats are present, and - for raster products -
the `.clr` and `.txt` files are included.

### Same basename for all extensions

All files representing the same legend must use exactly the same
basename.

For example:

- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.sld`
- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.qml`
- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.lyrx`
- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.clr`

Only the extension changes.

Do not add the format to the basename.

- Incorrect: `clms_vpp_vpp-minv_europe_R10m_yearly_v1_sld.sld`
- Correct: `clms_vpp_vpp-minv_europe_R10m_yearly_v1.sld`

## Filename components

### DatasetAlias

The filename must begin with the exact OData `datasetAlias`. The OData
`datasetAlias` is the same identifier as the STAC collection ID — they
refer to the same dataset and are interchangeable for legend naming
purposes.

For example:

- DatasetAlias: `clms_vlcc_tree-cover-density`
- Legend: `clms_vlcc_tree-cover-density_europe_R10m_yearly_v1.sld`

Do not remove or change any part of the datasetAlias.

- Incorrect: `tree-cover-density_europe_R10m_yearly_v1.sld`
- Incorrect: `clms_tree-cover-density_europe_R10m_yearly_v1.sld`
- Correct: `clms_vlcc_tree-cover-density_europe_R10m_yearly_v1.sld`

### Coverage

The coverage identifies the geographic area for which the legend
applies.

For pan-European products, use `europe`.

Examples include:

- `clms_vlcc_tree-cover-density_europe_R10m_yearly_v1.sld`
- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.sld`

Coverage should normally be written in lowercase.

For products with another coverage, use the agreed official coverage
identifier consistently.

### Coordinate reference system

Include the CRS only when it is needed to distinguish the legend or
product representation.

Common examples are:

- `utm`
- `laea`

A WSI example using UTM is:

`clms_wsi_sar-wet-snow_europe_utm_R60m_daily_v2_wsm.sld`

A WSI example using LAEA is:

`clms_wsi_ice-cover-duration_europe_laea_R100m_yearly_v1_icd-qa.sld`

When the CRS is not needed to identify the legend, omit it.

For example:

`clms_vlcc_tree-cover-density_europe_R10m_yearly_v1.sld`

A numeric EPSG code should not be included unless it is specifically
required to distinguish the legend.

### Resolution or scale

The resolution or scale token follows the *CLMS Product Filenaming -
Design Principles*, <a
href="https://library.land.copernicus.eu/guidelines/filenaming_clms-filenaming_design-principles_v1.html#sec-filenaming-p9"
target="_blank">Principle 9</a> - `R{value}[unit]` for raster,
`V{value}[unit]` for vector and point grid. It identifies the product
variant to which the legend applies.

Examples in complete filenames are:

- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.sld`
- `clms_vlcc_tree-cover-presence-change-confidence-layer_europe_R20m_3yearly_v1.sld`
- `clms_wsi_sar-wet-snow_europe_utm_R60m_daily_v2_wsm.sld`
- `clms_ua_land-cover-land-use_europe_V025ha_3yearly_v1_2021.sld`

### Temporal frequency

The temporal frequency describes how often the product is generated.

Examples include:

- `daily`
- `yearly`
- `3yearly`

Examples are:

- `clms_wsi_sar-wet-snow_europe_utm_R60m_daily_v2_wsm.sld`
- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.sld`
- `clms_vlcc_tree-cover-presence-change-confidence-layer_europe_R20m_3yearly_v1.sld`
- `clms_ua_land-cover-land-use_europe_V025ha_3yearly_v1_2021.sld`

The frequency is written as one lowercase word: `3yearly`.

### Legend version

Use a lowercase legend version such as:

- `v1`
- `v2`
- `v3`

For example:

`clms_vpp_vpp-eosv_europe_R10m_yearly_v1.sld`

The version in the legend filename refers to the standardised legend
version. It does not need to copy the version from an old or legacy
filename.

For example:

- Legacy name: `hrvpp_eosv_v2`
- Standardised name: `clms_vpp_vpp-eosv_europe_R10m_yearly_v1`

The standardised legend starts with `v1` because it is the first version
created under the new naming standard.

### Optional variant

Add a variant when more than one legend is needed for the same
datasetAlias, coverage, resolution, frequency and version.

The variant is placed after the legend version.

The main ICD legend is:

`clms_wsi_ice-cover-duration_europe_laea_R100m_yearly_v1.sld`

The quality flag variant is:

`clms_wsi_ice-cover-duration_europe_laea_R100m_yearly_v1_icd-qa.sld`

Both files are placed inside the folder:

`clms_wsi_ice-cover-duration`

Other variant examples include:

- `wsm`
- `qflag`
- `icd-qa`

A WSI example is:

`clms_wsi_sar-wet-snow_europe_utm_R60m_daily_v2_wsm.sld`

Variants should be short, meaningful and lowercase. A hyphen may be used
inside a compound variant such as `icd-qa`.

### Optional reference year

Add a year at the end of the filename only when the legend content
changes according to the product reference year.

A VLCC example is:

`clms_vlcc_main-crop-emergence_europe_R10m_yearly_v1_2018.sld`

An Urban Atlas example is:

`clms_ua_land-cover-land-use_europe_V025ha_3yearly_v1_2021.sld`

Other year-specific examples include:

- `clms_vpp_vpp-sosd_europe_R10m_yearly_v1_2024.sld`
- `clms_vpp_vpp-maxd_europe_R10m_yearly_v1_2024.sld`
- `clms_vpp_vpp-eosd_europe_R10m_yearly_v1_2024.sld`

Do not include a year when the same legend applies to every reference
year.

For example:

`clms_vpp_vpp-minv_europe_R10m_yearly_v1.sld`

## Separators and writing rules

Separators and characters follow the *CLMS Product Filenaming - Design
Principles*, <a
href="https://library.land.copernicus.eu/guidelines/filenaming_clms-filenaming_design-principles_v1.html#sec-filenaming-p2"
target="_blank">Principle 2</a> and <a
href="https://library.land.copernicus.eu/guidelines/filenaming_clms-filenaming_design-principles_v1.html#sec-filenaming-p4"
target="_blank">Principle 4</a>: `_` separates the components, `-` stays
inside compound terms of the `datasetAlias` or a variant, and no spaces
are used. Do not replace existing hyphens in the official `datasetAlias`
with underscores. The components of
`clms_vpp_vpp-minv_europe_R10m_yearly_v1` are `clms_vpp_vpp-minv`,
`europe`, `R10m`, `yearly` and `v1`.

Legend filenames are lowercase throughout - `europe`, `yearly`, `utm`,
`laea`, `v1`, `qflag` - because the `datasetAlias` is lowercase in
OData. This is the one deliberate difference from Principle 2, which
otherwise requires uppercase. An official resolution or scale notation
keeps its agreed form, such as `V025ha`, and file extensions are
lowercase.

## Multiple resolutions

When the same legend applies to more than one product resolution, a
separate standardised file must be created for every applicable
resolution.

The legend content may be identical, but the filenames must identify the
different resolutions.

For example:

- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.sld`
- `clms_vpp_vpp-minv_europe_R100m_yearly_v1.sld`

The same rule applies to all required formats:

- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.qml`
- `clms_vpp_vpp-minv_europe_R100m_yearly_v1.qml`
- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.lyrx`
- `clms_vpp_vpp-minv_europe_R100m_yearly_v1.lyrx`
- `clms_vpp_vpp-minv_europe_R10m_yearly_v1.clr`
- `clms_vpp_vpp-minv_europe_R100m_yearly_v1.clr`

The colour classes and labels may be identical, but every applicable
resolution must have its own complete legend file set.

## Examples by product family

### VLCC

For Tree Cover Density, the folder is:

`clms_vlcc_tree-cover-density`

The corresponding legend is:

`clms_vlcc_tree-cover-density_europe_R10m_yearly_v1.sld`

For Tree Cover Presence Change Confidence Layer, the folder is:

`clms_vlcc_tree-cover-presence-change-confidence-layer`

The corresponding legend is:

`clms_vlcc_tree-cover-presence-change-confidence-layer_europe_R20m_3yearly_v1.sld`

For a year-specific Main Crop Emergence legend, an example is:

`clms_vlcc_main-crop-emergence_europe_R10m_yearly_v1_2018.sld`

### WSI

For SAR Wet Snow, the folder is:

`clms_wsi_sar-wet-snow`

A corresponding legend is:

`clms_wsi_sar-wet-snow_europe_utm_R60m_daily_v2_wsm.sld`

This filename contains:

- the exact datasetAlias;
- European coverage;
- UTM;
- 60 m resolution;
- daily frequency;
- version 2;
- the `wsm` variant.

For Ice Cover Duration, the folder is:

`clms_wsi_ice-cover-duration`

A corresponding legend is:

`clms_wsi_ice-cover-duration_europe_laea_R100m_yearly_v1_icd-qa.sld`

This filename includes LAEA and the `icd-qa` variant because they are
needed to identify the legend correctly.

### Urban Atlas

For Land Cover/Land Use, the folder is:

`clms_ua_land-cover-land-use`

A year-specific legend is:

`clms_ua_land-cover-land-use_europe_V025ha_3yearly_v1_2021.sld`

The filename includes:

- the exact datasetAlias;
- European coverage;
- the official `V025ha` scale notation;
- three-yearly frequency;
- legend version 1;
- the 2021 reference year.

For Building Height, the folder is:

`clms_ua_building-height`

All legend files must begin with the same datasetAlias, for example:

`clms_ua_building-height_europe_<resolution-or-scale>_<frequency>_<version>.<extension>`

## Information that should not be included

Anything not required to identify the legend is excluded, on the same
principle as the *CLMS Product Filenaming - Design Principles*, <a
href="https://library.land.copernicus.eu/guidelines/filenaming_clms-filenaming_design-principles_v1.html#sec-filenaming-p14"
target="_blank">Principle 14</a>, which keeps the production date in
metadata. In legend filenames this excludes the production date, the
legend creation date, the delivery date, the source folder, descriptive
text, the file format inside the basename, processing information,
legacy names and legacy version numbers, the CRS when it does not
distinguish the legend, and a year when the legend is not year-specific.

For example:

- Legacy name: `hrvpp_minv_v2`
- Standardised name: `clms_vpp_vpp-minv_europe_R10m_yearly_v1`

Another example is:

- Legacy name: `hrvpp_ppi_30k_v2`
- Standardised name: `clms_vpp_st-ppi_europe_R10m_yearly_v1`

## Recommended process for a new legend

1.  Confirm the exact OData `datasetAlias`.
2.  Create a folder named `<datasetAlias>`.
3.  Build the filename using:

`<datasetAlias>_<coverage>[_<crs>]_<resolution-or-scale>_<frequency>_<version>[_<variant>][_<year>].<extension>`

4.  Create the required `.sld`, `.qml` and `.lyrx` files.
5.  For raster products, create a `.clr` and a `.txt` file when
    applicable.
6.  Confirm that all files use exactly the same basename.
7.  Confirm that internal style names and titles use the standardised
    basename.
8.  Create separate files for every applicable resolution.
9.  Place the completed folder under the GitHub repository’s
    `colourmaps` directory.

## Final checklist

Before adding a legend to the repository, confirm that:

- the folder name is exactly the OData `datasetAlias`;
- the filename starts with the exact datasetAlias;
- the correct coverage is included;
- the resolution or scale is included;
- the temporal frequency is included;
- the legend version is included;
- the CRS is included only when required;
- the variant is included only when required;
- the year is included only for year-specific legends;
- the separator and character rules of the filenaming principles (<a
  href="https://library.land.copernicus.eu/guidelines/filenaming_clms-filenaming_design-principles_v1.html#sec-filenaming-p2"
  target="_blank">Principle 2</a> and <a
  href="https://library.land.copernicus.eu/guidelines/filenaming_clms-filenaming_design-principles_v1.html#sec-filenaming-p4"
  target="_blank">Principle 4</a>) are met, lowercase throughout;
- the required `.sld`, `.qml` and `.lyrx` files are present;
- for raster products, a `.clr` and a `.txt` file are included when
  applicable;
- `.lyr` files are not required;
- all extensions use exactly the same basename;
- internal names and titles have been updated;
- separate files are provided for every applicable resolution;
- unnecessary legacy information has been removed;
- the completed folder is placed in the GitHub `colourmaps` directory.
