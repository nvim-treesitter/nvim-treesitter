[
  (compound_statement)
  (loop_statement)
  (struct_declaration)
  (type_constructor_or_function_call_expression)
] @indent

; the parameter list does not include the parentheses
((parameter_list) @indent @extend
  (#set! scope "header"))

(function_declaration
  "(" @indent @extend)

[
  ")"
  "}"
  "else"
] @outdent

[
  (line_comment)
  (block_comment)
] @opaque

(ERROR
  [
    "("
    "{"
  ] @indent @extend)
