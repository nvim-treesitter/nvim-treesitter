((conditional) @match.scope
  (#not-has-parent? @match.scope conditional))

(conditional
  [
    "if"
    "then"
    "else"
  ] @match)
