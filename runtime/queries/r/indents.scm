[
  (braced_expression)
  (call)
  (parenthesized_expression)
] @indent

(binary_operator
  rhs: (_) @_no_indent
  (#not-kind-eq? @_no_indent "function_definition")) @indent

; bodies without braces
([
  (if_statement
    consequence: (_) @indent)
  (if_statement
    alternative: (_) @indent)
  (for_statement
    body: (_) @indent)
  (while_statement
    body: (_) @indent)
  (repeat_statement
    body: (_) @indent)
]
  (#not-kind-eq? @indent "braced_expression" "if_statement")
  (#set! scope "header"))

[
  ")"
  "}"
] @outdent

(parameters
  .
  (parameter
    name: (identifier)) @anchor) @align

(comment) @opaque
