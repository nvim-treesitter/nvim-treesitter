((ifExpr) @match.scope
  (#not-has-parent? @match.scope ifExpr))

(ifExpr
  [
    "if"
    "else"
  ] @match)
