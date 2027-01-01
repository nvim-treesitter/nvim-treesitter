[
  (if)
  (match)
  (switch)
  (try)
] @match.scope

[
  (for)
  (while)
  (until)
  (loop)
] @match.scope.loop

[
  "if"
  "else if"
  "else"
  "match"
  "switch"
  "try"
  "catch"
  "finally"
] @match

[
  "for"
  "while"
  "until"
  "loop"
] @match @match.loop

(break) @match.loop

(continue) @match.loop
