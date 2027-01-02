[
  (binding)
  (if_expression)
  (indented_string_expression)
  (let_expression)
  (list_expression)
  (parenthesized_expression)
] @indent

([
  (attrset_expression)
  (rec_attrset_expression)
] @indent
  (#not-has-parent? @indent if_expression))

[
  ")"
  "]"
  "}"
  "else"
  "in"
] @outdent

(indented_string_expression
  "''" @outdent .)

; `else if` is not nested
(if_expression
  alternative: (if_expression) @outdent)

[
  (comment)
  (string_fragment)
] @opaque

; (the lines of a condition keep their indent)
(if_expression
  condition: (_) @opaque)

(ERROR
  [
    "then"
    "let"
  ] @indent @extend)
