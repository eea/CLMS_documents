-- PDF (Typst) colours for the authoring templates' instruction boxes. The
-- typst writer drops classes, so .yellow-box / .grey-box / .blue-box only
-- had colour in HTML (_meta/theme/styles.css). Divs become a filled block,
-- spans a highlight. Colours match styles.css.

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
