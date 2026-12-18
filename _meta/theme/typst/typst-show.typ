#show: doc => article(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(by-author)$
  authors: (
$for(by-author)$
$if(it.name.literal)$
    ( name: [$it.name.literal$] ),
$endif$
$endfor$
  ),
$endif$
$if(date)$
  date: [$date$],
$endif$
$if(version)$
  version: [$version$],
$endif$
  // Per-document contact selection: false (default), eea, jrc, eea,jrc / jrc,eea.
  // Always passed as a string so a boolean `contact: false` reaches the
  // template as "false"; empty string means the default ("false").
  contact: "$contact$",
  // Portal URL rendered in the front-page metadata block; empty string defaults
  // to https://land.copernicus.eu/ inside the template.
  website_url: "$website-url$",
$if(license)$
  license_text: [$license$],
$endif$
$if(license-url)$
  license_url: [$license-url$],
$endif$
$if(abstract)$
  abstract: [$abstract$],
$endif$
$if(abstract-title)$
  abstract-title: [$abstract-title$],
$endif$
$if(toc)$
  toc: $toc$,
$endif$
$if(toc-title)$
  toc_title: [$toc-title$],
$endif$
$if(toc-depth)$
  toc_depth: $toc-depth$,
$endif$
$if(toc-indent)$
  toc_indent: $toc-indent$,
$endif$
$if(section-numbering)$
  sectionnumbering: "$section-numbering$",
$endif$
$if(lang)$
  lang: "$lang$",
$endif$
$if(fontsize)$
  fontsize: $fontsize$,
$endif$
$if(mainfont)$
  font: ("$mainfont$",),
$endif$
  doc,
)
