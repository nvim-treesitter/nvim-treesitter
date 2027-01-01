((ite_expr) @match.scope
  (#not-has-parent? @match.scope ite_expr))

(ite_expr
  [
    "if"
    "then"
    "else"
  ] @match)
