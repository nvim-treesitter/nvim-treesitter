[
  (argument_list)
  (case_statement)
  (compound_statement)
  (parameter_list)
  (struct_fields)
] @indent

[
  ")"
  "}"
] @outdent

(comment) @opaque

; unfinished code
(ERROR
  [
    "("
    "{"
  ] @indent @extend)
