((if_term) @match.scope
  (#not-has-parent? @match.scope if_term))

(if_term
  [
    "if"
    "then"
    "else"
  ] @match)
