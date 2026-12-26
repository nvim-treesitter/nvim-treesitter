[
  (arguments)
  (binary_expression)
  (block)
  (enum_declaration)
  (for_expression)
  (for_statement)
  (if_expression)
  (if_statement)
  (initializer_list)
  (parameters)
  (struct_declaration)
  (switch_expression)
  (union_declaration)
  (while_expression)
  (while_statement)
] @indent

[
  ")"
  "]"
  "}"
  "else"
] @outdent

[
  (comment)
  (multiline_string)
] @opaque

(ERROR
  [
    "("
    "{"
  ] @indent @extend)
