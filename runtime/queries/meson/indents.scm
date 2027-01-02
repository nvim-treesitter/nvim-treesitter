[
  (dictionaries)
  (foreach_command)
  (if_condition)
  (list)
  (normal_command)
  (ternaryoperator)
] @indent

(expression_statement
  object: (_)) @indent

[
  ")"
  "]"
  "}"
  (elseif_command)
  (else_command)
  "endif"
  "endforeach"
] @outdent

(comment) @opaque

; an unfinished ternary
(ERROR
  "?" @indent @extend)
