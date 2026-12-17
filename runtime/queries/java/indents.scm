[
  (annotation_argument_list)
  (annotation_type_body)
  (argument_list)
  (array_initializer)
  (block)
  (class_body)
  (constructor_body)
  (element_value_array_initializer)
  (enum_body)
  (formal_parameters)
  (interface_body)
  (switch_block)
] @indent

; method chains (the statement is captured, so that this also applies before the `;` is typed)
(expression_statement
  (method_invocation)) @indent

[
  ")"
  "]"
  "}"
] @outdent

; (lines in broken code keep their indent)
[
  (line_comment)
  (block_comment)
  (ERROR)
] @opaque

(ERROR
  [
    "("
    "{"
  ] @indent @extend)
