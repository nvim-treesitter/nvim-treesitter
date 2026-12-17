[
  (array_expression)
  (assert_statement)
  (assignment_statement)
  (block)
  (constant_declaration)
  (expression_statement)
  (function_arguments)
  (function_parameters)
  (items_block)
  (loop_statement)
  (mapping_declaration)
  (parenthesized_expression)
  (record_declaration)
  (return_statement)
  (struct_declaration)
  (struct_expression)
  (tuple_expression)
  (variable_declaration)
] @indent

([
  (function_parameters)
  (function_arguments)
]
  "("
  .
  (_) @anchor) @align

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (ERROR)
] @opaque
