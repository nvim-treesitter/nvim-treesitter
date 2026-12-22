[
  ; control flow
  (if_expression)
  (while_expression)
  (for_expression)
  ; classes
  (class_declaration)
  (class_type)
  ; groups
  (let_expression)
  (sequence_expression)
  ; functions and methods
  (parameters)
  (function_call)
  (method_call)
  (function_declaration)
  (primitive_declaration)
  (method_declaration)
  ; values and expressions
  (array_value)
  (array_expression)
  (record_expression)
  (record_type)
  (variable_declaration)
] @indent

[
  "then"
  "else"
  "do"
  "to"
  "in"
  "end"
  "of"
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (string_literal)
] @opaque
