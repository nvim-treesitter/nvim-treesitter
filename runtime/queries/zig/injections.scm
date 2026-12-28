((comment) @injection.content
  (#set! injection.language "comment"))

; Only the template is assembly; the other strings are constraints. Each line is parsed on its own.
(asm_expression
  [
    (string
      (string_content) @injection.content)
    (multiline_string
      (string_content) @injection.content)
  ]
  (#set! injection.language "asm"))
