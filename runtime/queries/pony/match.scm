[
  (if_statement)
  (match_statement)
  (try_statement)
] @match.scope

[
  (while_statement)
  (for_statement)
  (repeat_statement)
] @match.scope.loop

[
  "if"
  "elseif"
  "else"
  "match"
  "try"
  "until"
  "end"
] @match

[
  "while"
  "for"
  "repeat"
] @match @match.loop

(do_block
  "do" @match.loop)

(break_statement
  "break" @match.loop)

(continue_statement
  "continue" @match.loop)

(while_statement
  (do_block
    "end" @match.loop))

(for_statement
  (do_block
    "end" @match.loop))

(repeat_statement
  "end" @match.loop)
