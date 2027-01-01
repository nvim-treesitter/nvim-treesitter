((if_then_else) @match.scope
  (#not-has-parent? @match.scope if_then_else))

(if_then_else
  [
    "IF"
    "THEN"
    "ELSE"
  ] @match)

[
  (pcal_algorithm)
  (pcal_if)
  (pcal_either)
  (pcal_with)
  (let_in)
] @match.scope

(pcal_while) @match.scope.loop

(pcal_algorithm_start) @match

(pcal_algorithm_body
  "begin" @match)

(pcal_algorithm
  "end" @match)

(pcal_if
  .
  "if" @match)

(pcal_if
  [
    "elsif"
    "else"
  ] @match)

(pcal_either
  .
  "either" @match)

(pcal_either
  "or" @match)

(pcal_with
  .
  "with" @match)

(pcal_while
  .
  "while" @match)

(let_in
  [
    "LET"
    "IN"
  ] @match)

[
  (pcal_end_if)
  (pcal_end_either)
  (pcal_end_with)
  (pcal_end_while)
] @match
