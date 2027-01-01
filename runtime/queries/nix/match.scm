((if_expression) @match.scope
  (#not-has-parent? @match.scope if_expression))

(if_expression
  [
    "if"
    "then"
    "else"
  ] @match)
