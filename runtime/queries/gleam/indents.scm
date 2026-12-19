; Gleam indents similar to Rust and JavaScript
[
  (anonymous_function)
  (assert)
  (case)
  (case_clause)
  (constant)
  (external_function)
  (function)
  (let)
  (list)
  (todo)
  (tuple)
  (type_alias)
  (type_definition)
  (unqualified_imports)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; Gleam pipelines are not indented, but other binary expression chains are
((binary_expression
  operator: _ @_operator) @indent
  (#not-eq? @_operator "|>"))
