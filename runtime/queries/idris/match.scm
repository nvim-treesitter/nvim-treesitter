((exp_if) @match.scope
  (#not-has-parent? @match.scope exp_if))

(exp_if
  [
    "if"
    "then"
    "else"
  ] @match)
