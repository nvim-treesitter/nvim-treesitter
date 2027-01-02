[
  (argument_list)
  (binary_operator)
  (dictionary)
  (dictionary_comprehension)
  (for_statement)
  (function_definition)
  (if_statement)
  (lambda)
  (list)
  (list_comprehension)
  (list_pattern)
  (parameters)
  (parenthesized_expression)
  (set)
  (set_comprehension)
  (tuple)
  (tuple_pattern)
  (while_statement)
  (with_statement)
] @indent

([
  (argument_list)
  (parameters)
  (tuple)
]
  "("
  .
  (_) @anchor) @align

(if_statement
  condition: (parenthesized_expression
    "("
    .
    (_) @anchor) @align)

(ERROR
  "("
  .
  (_) @anchor) @align

[
  ")"
  "]"
  "}"
  (elif_clause)
  (else_clause)
] @outdent

(string) @opaque
