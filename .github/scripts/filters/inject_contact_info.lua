-- Injects the standard contact block at the top of each document. Wired up
-- for HTML only — the Typst template renders the contact itself (see
-- _meta/theme/typst/typst-template.typ).
--
-- The block is selected by the `contact` frontmatter value:
--   eea (default) -> templates/contact_template.md
--   jrc           -> templates/contact_jrc.md
--   shared        -> templates/contact_shared.md  (EEA + JRC)
--   false         -> no contact block injected

local filter_dir = debug.getinfo(1, "S").source:match("@?(.*/)") or ""
local templates_dir = filter_dir .. "../../templates/"

local CONTACT_TEMPLATES = {
  eea = "contact_template.md",
  jrc = "contact_jrc.md",
  shared = "contact_shared.md",
}

-- Normalise the `contact` metadata value: nil -> "eea", false -> "false".
function contact_key(meta)
  local c = meta.contact
  if c == nil then
    return "eea"
  elseif c == false then
    return "false"
  end
  return pandoc.utils.stringify(c):lower()
end

function read_contact_template(key)
  if key == "false" then
    return nil
  end
  local name = CONTACT_TEMPLATES[key] or CONTACT_TEMPLATES.eea
  local file = io.open(templates_dir .. name, "r")
  if not file then
    return nil
  end
  local content = file:read("*all")
  file:close()
  return content
end

function Pandoc(doc)
  local key = contact_key(doc.meta)
  if key == "false" then
    return doc
  end

  local contact_content = read_contact_template(key)
  if not contact_content then
    return doc  -- no template on disk → leave the document untouched
  end

  local contact_doc = pandoc.read(contact_content, "markdown")

  -- Prepend the contact blocks, then the document's own blocks.
  local new_blocks = {}
  for i, block in pairs(contact_doc.blocks) do
    table.insert(new_blocks, block)
  end
  for i, block in pairs(doc.blocks) do
    table.insert(new_blocks, block)
  end

  return pandoc.Pandoc(new_blocks, doc.meta)
end
