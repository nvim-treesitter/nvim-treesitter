([
  (junk)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

; LaTeX in a value, but not in names of files and addresses
((field
  name: (identifier) @_name
  value: (value
    (token) @injection.content))
  (#not-any-of? @_name
    "doi" "Doi" "DOI" "eprint" "Eprint" "EPRINT" "file" "File" "FILE" "url" "Url" "URL")
  (#lua-match? @injection.content "[\\$]")
  (#set! injection.include-children)
  (#set! injection.language "tex"))
