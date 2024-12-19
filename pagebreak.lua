-- Lua filter to insert page breaks between files
function Pandoc(doc)
  -- Insert \newpage before every document's content
  local raw = pandoc.RawBlock('latex', '\\newpage')
  table.insert(doc.blocks, 1, raw)
  return doc
end
