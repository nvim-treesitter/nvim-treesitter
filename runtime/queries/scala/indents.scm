[
  (template_body)
  (block)
  (parameters)
  (arguments)
  (match_expression)
  (splice_expression)
  (import_declaration)
  (function_definition)
  "match"
  ":"
  "="
] @indent

(ERROR
  ":") @indent

(ERROR
  "=") @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (interpolated_string)
  (string)
] @opaque
