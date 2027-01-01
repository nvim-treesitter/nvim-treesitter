((if) @match.scope
  (#not-has-parent? @match.scope if))

(if
  [
    "if"
    "then"
    "else"
  ] @match)
