((if_then_else_expression) @match.scope
  (#not-has-parent? @match.scope if_then_else_expression))

(if_then_else_expression
  [
    "if"
    "then"
    "else"
  ] @match)
