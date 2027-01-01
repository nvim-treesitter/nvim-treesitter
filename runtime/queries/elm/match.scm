((if_else_expr) @match.scope
  (#not-has-parent? @match.scope if_else_expr))

(if_else_expr
  [
    "if"
    "then"
    "else"
  ] @match)
