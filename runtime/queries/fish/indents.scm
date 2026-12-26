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

(comment) @opaque
