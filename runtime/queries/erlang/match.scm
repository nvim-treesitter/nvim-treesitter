[
  (case_expr)
  (if_expr)
  (receive_expr)
  (block_expr)
  (try_expr)
  (anonymous_fun)
  (maybe_expr)
] @match.scope

[
  "case"
  "if"
  "receive"
  "begin"
  "try"
  "maybe"
  "end"
  "of"
  "after"
] @match

(anonymous_fun
  "fun" @match)

(try_expr
  "catch" @match)
