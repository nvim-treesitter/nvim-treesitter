[
  (if_statement)
  (try_statement)
] @match.scope

[
  (for_statement)
  (while_statement)
] @match.scope.loop

[
  "IF"
  "ELSE IF"
  "ELSE"
  "TRY"
  "EXCEPT"
  "FINALLY"
  "END"
] @match

[
  "FOR"
  "WHILE"
] @match @match.loop

(break_statement) @match.loop

(continue_statement) @match.loop

(for_statement
  "END" @match.loop)

(while_statement
  "END" @match.loop)
