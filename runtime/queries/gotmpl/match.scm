[
  (if_action)
  (with_action)
  (define_action)
  (block_action)
] @match.scope

(range_action) @match.scope.loop

[
  "if"
  "with"
  "define"
  "block"
  "else"
  "end"
] @match

"range" @match @match.loop

(break_action
  "break" @match.loop)

(continue_action
  "continue" @match.loop)

(range_action
  "end" @match.loop)
