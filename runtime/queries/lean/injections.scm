([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

; `/-- … -/` and `/-! … -/`
([
  (doc_comment)
  (module_doc_comment)
] @injection.content
  (#offset! @injection.content 0 3 0 -2)
  (#set! injection.language "markdown"))
