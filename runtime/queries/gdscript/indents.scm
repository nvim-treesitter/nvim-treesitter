[
  (class_definition)
  (constructor_definition)
  (for_statement)
  (function_definition)
  (get_body)
  (if_statement)
  (lambda)
  (match_body)
  (match_statement)
  (pattern_section)
  (set_body)
  (setget)
  (while_statement)
] @indent @extend

[
  (elif_clause)
  (else_clause)
] @outdent

[
  (pass_statement)
  (continue_statement)
  (break_statement)
  (return_statement)
] @extend.prevent-once

; (the parser consumes whitespace greedily, so lines in brackets and in broken code keep their
; indent)
[
  (string)
  (comment)
  (array)
  (dictionary)
  (parenthesized_expression)
  (ERROR)
] @opaque

(ERROR
  [
    "["
    "("
    "{"
  ] @indent @extend)
