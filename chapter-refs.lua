-- Prints the list of sources cited in the current file inside
--   ::: {#chapter-refs}
--   :::
-- Quarto allows only one full reference list (#refs) per book, which is in
-- references.qmd. This filter builds a separate list for each chapter.

function Pandoc(doc)
  local has_div = false
  doc:walk { Div = function(d) if d.identifier == "chapter-refs" then has_div = true end end }
  if not has_div then return nil end

  local refs = pandoc.utils.references(doc)
  if #refs == 0 then return nil end

  local meta = pandoc.Meta {
    references = refs,
    csl = doc.meta.csl,
    lang = doc.meta.lang,
    nocite = pandoc.MetaInlines { pandoc.Cite({ pandoc.Str "@*" }, { pandoc.Citation("*", "AuthorInText") }) }
  }
  local out = pandoc.utils.citeproc(pandoc.Pandoc({}, meta))

  local entries = pandoc.List()
  out:walk {
    Div = function(d)
      if d.classes:includes("csl-entry") then
        d.identifier = ""   -- the id belongs to the entry on the References page
        entries:insert(d)
      end
    end
  }

  return doc:walk {
    Div = function(d)
      if d.identifier == "chapter-refs" then
        d.content = entries
        d.classes = { "references", "csl-bib-body", "hanging-indent" }
        return d
      end
    end
  }
end
