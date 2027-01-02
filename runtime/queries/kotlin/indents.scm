[
  (catch_block)
  (class_body)
  (collection_literal)
  (control_structure_body)
  (enum_class_body)
  (finally_block)
  (function_body)
  (function_value_parameters)
  (indexing_suffix)
  (lambda_literal)
  (navigation_expression)
  (primary_constructor)
  (property_declaration)
  (try_expression)
  (type_arguments)
  (value_arguments)
  (when_entry)
  (when_expression)
] @indent

; method chains: the call includes the arguments of the last method
(call_expression
  (navigation_expression)) @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (line_comment)
  (multiline_comment)
  (string_literal)
] @opaque

; unfinished code
(ERROR
  [
    "("
    "["
    "{"
  ] @indent @extend)
