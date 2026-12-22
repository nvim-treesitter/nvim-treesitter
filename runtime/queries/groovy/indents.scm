[
  (closure)
  (map)
  (list)
  (argument_list)
  (parameter_list)
  (for_parameters)
] @indent

((for_loop
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "closure"))

[
  "}"
  ")"
  "]"
] @outdent
