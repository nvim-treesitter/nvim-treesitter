[
  (function_definition)
  (function_declaration)
  (field)
  (do_statement)
  (method_index_expression)
  (while_statement)
  (repeat_statement)
  (if_statement)
  (for_statement)
  (return_statement)
  (table_constructor)
  (arguments)
] @indent

[
  "end"
  "until"
  "then"
  "elseif"
  "else"
  "}"
  ")"
] @outdent

(for_statement
  "do" @outdent)

(while_statement
  "do" @outdent)

[
  (comment)
  (string)
] @opaque

; unfinished code
(ERROR
  "function") @indent @extend

; TODO: required for tree-sitter 0.27.x; drop when stable has >=0.28
(ERROR
  "then") @indent @extend
