((exp_if) @match.scope
  (#not-has-parent? @match.scope else_block))

(if_block
  "if" @match)

(then_block
  "then" @match)

(else_block
  "else" @match)
