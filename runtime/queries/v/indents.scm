[
  (import_declaration)
  (const_declaration)
  (type_declaration)
  (type_initializer)
  (block)
  (map_init_expression)
  (call_expression)
  (parameter_list)
] @indent

"}" @outdent

(parameter_list
  ")" @outdent)

[
  (line_comment)
  (block_comment)
] @opaque
