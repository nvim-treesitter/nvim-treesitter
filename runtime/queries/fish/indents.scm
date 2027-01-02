[
  (function_definition)
  (while_statement)
  (for_statement)
  (if_statement)
  (begin_statement)
  (switch_statement)
] @indent

[
  "else" ; else and else if must both start the line with "else", so tag the string directly
  "case"
  "end"
] @outdent

[
  (comment)
  (single_quote_string)
] @opaque

; (but not commands inside a string)
((double_quote_string) @opaque
  (#not-lua-match? @opaque "%$%("))
