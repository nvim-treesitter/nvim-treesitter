[
  (arguments)
  (array)
  (binary_expression)
  (compound_statement)
  (enum_declaration)
  (member_declarations)
  (parameters)
  (selection_expression)
  (switch_case)
  (switch_default)
  (switch_statement)
] @indent

; method chains: the call includes the arguments of the last method
(call_expression
  function: (selection_expression)) @indent

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque

; unfinished code
(ERROR
  [
    "("
    "["
    "{"
  ] @indent @extend)
