([
  (line_comment)
  (block_comment_content)
  (xml_doc)
] @injection.content
  (#set! injection.language "comment"))

((xml_doc)+ @injection.content
  (#any-lua-match? @injection.content "^///%s*<")
  (#offset! @injection.content 0 3 0 0)
  (#set! injection.language "xml"))
