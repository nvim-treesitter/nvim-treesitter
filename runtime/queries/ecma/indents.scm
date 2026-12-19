[
  (arguments)
  (array)
  (binary_expression)
  (class_body)
  (export_clause)
  (formal_parameters)
  (member_expression)
  (named_imports)
  (object)
  (object_pattern)
  (parenthesized_expression)
  (statement_block)
  (switch_body)
  (switch_case)
  (switch_default)
  (template_substitution)
  (ternary_expression)
] @indent

; method chains: the call includes the arguments of the last method
(call_expression
  function: (member_expression)) @indent

[
  ")"
  "}"
  "]"
] @outdent

; bodies and values on the line after their header
(if_statement
  consequence: (_) @indent
  (#not-kind-eq? @indent "statement_block")
  (#set! scope "header"))

(else_clause
  (_) @indent
  (#not-kind-eq? @indent "statement_block" "if_statement")
  (#set! scope "header"))

(arrow_function
  body: (_) @indent
  (#not-kind-eq? @indent "statement_block")
  (#set! scope "header"))

(variable_declarator
  value: (_) @indent
  (#set! scope "header"))

(assignment_expression
  right: (_) @indent
  (#set! scope "header"))

[
  (comment)
  (template_string)
] @opaque

; unfinished code
(ERROR
  [
    "{"
    "("
    "["
  ] @indent @extend)
