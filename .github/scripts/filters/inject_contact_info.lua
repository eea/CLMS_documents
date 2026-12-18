-- Injects the standard contact block at the top of each document. Wired up
-- for HTML only — the Typst template renders the contact itself (see
-- _meta/theme/typst/typst-template.typ).
--
-- The block is selected by the `contact` frontmatter value:
--   false (default) -> no contact block injected
--   eea             -> templates/contact_eea.md
--   jrc             -> templates/contact_jrc.md
--   eea,jrc         -> both in order (or jrc,eea), with a single Contact: heading

local filter_dir = debug.getinfo(1, "S").source:match("@?(.*/)") or ""
local templates_dir = filter_dir .. "../../templates/"

local CONTACT_TEMPLATES = {
  eea = "contact_eea.md",
  jrc = "contact_jrc.md",
}

-- Return an ordered list of org keys (e.g. {"eea", "jrc"}), or nil for false.
function parse_contact_keys(meta)
  local c = meta.contact
  if c == nil or c == false then
    return nil
  end
  local raw = pandoc.utils.stringify(c):lower()
  if raw == "false" or raw == "none" then
    return nil
  end
  local keys = {}
  for part in raw:gmatch("[^,]+") do
    local k = part:match("^%s*(.-)%s*$")
    if CONTACT_TEMPLATES[k] then
      table.insert(keys, k)
    end
  end
  if #keys == 0 then
    return nil
  end
  return keys
end

function read_contact_template(key)
  local name = CONTACT_TEMPLATES[key]
  if not name then
    return nil
  end
  local file = io.open(templates_dir .. name, "r")
  if not file then
    return nil
  end
  local content = file:read("*all")
  file:close()
  return content
end

local DEFAULT_WEBSITE_URL = "https://land.copernicus.eu/"
local DEFAULT_LICENSE_TEXT = "CC BY 4.0"
local DEFAULT_LICENSE_URL = "https://creativecommons.org/licenses/by/4.0/"

function resolve_website_url(meta)
  local w = meta["website-url"]
  if w == nil then
    return DEFAULT_WEBSITE_URL
  end
  local s = pandoc.utils.stringify(w):match("^%s*(.-)%s*$")
  if s == "" then
    return DEFAULT_WEBSITE_URL
  end
  return s
end

function resolve_license(meta)
  local text = ""
  if meta.license then
    if type(meta.license) == "table" and meta.license.text then
      text = pandoc.utils.stringify(meta.license.text):match("^%s*(.-)%s*$")
    else
      text = pandoc.utils.stringify(meta.license):match("^%s*(.-)%s*$")
    end
  end
  local url = meta["license-url"] and pandoc.utils.stringify(meta["license-url"]):match("^%s*(.-)%s*$") or ""
  if text == "" then text = DEFAULT_LICENSE_TEXT end
  if url == "" then url = DEFAULT_LICENSE_URL end
  return text, url
end

function Pandoc(doc)
  local keys = parse_contact_keys(doc.meta)
  local new_blocks = {}

  local website_url = resolve_website_url(doc.meta)
  local lic_text, lic_url = resolve_license(doc.meta)
  local header_md = string.format(
    "Website: [%s](%s)\\\nLicense: [%s](%s)\n",
    website_url, website_url, lic_text, lic_url
  )
  local header_doc = pandoc.read(header_md, "markdown")
  for _, block in pairs(header_doc.blocks) do
    table.insert(new_blocks, block)
  end

  if keys then
    for idx, key in ipairs(keys) do
      local content = read_contact_template(key)
      if content then
        -- Only keep the leading `**Contact:**` heading on the first block.
        if idx > 1 then
          content = content:gsub("^%s*\\%s*\n%*%*Contact:%*%*%s*\n", "\n")
        end
        local contact_doc = pandoc.read(content, "markdown")
        for _, block in pairs(contact_doc.blocks) do
          table.insert(new_blocks, block)
        end
      end
    end
  end

  if #new_blocks == 0 then
    return doc
  end

  for _, block in pairs(doc.blocks) do
    table.insert(new_blocks, block)
  end

  return pandoc.Pandoc(new_blocks, doc.meta)
end
