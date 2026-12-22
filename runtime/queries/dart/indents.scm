[
  (arguments)
  (block)
  (class_body)
  (formal_parameter_list)
  (function_body)
  (function_expression_body)
  (initializers)
  (list_literal)
  (return_statement)
  (switch_block)
  (switch_statement_case)
  (switch_statement_default)
  (try_statement)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; the statements of a case, until `break` or `return`
[
  (switch_statement_case)
  (switch_statement_default)
] @extend

[
  (break_statement)
  (return_statement)
] @extend.prevent-once

(comment) @opaque

(ERROR
  [
    "("
    "["
    "{"
  ] @indent @extend)
