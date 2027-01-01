(if_statement) @match.scope

[
  (for_statement)
  (while_statement)
] @match.scope.loop

(if_statement
  "if" @match)

(elif_clause
  "elif" @match)

(else_clause
  "else" @match)

(for_statement
  "for" @match @match.loop)

(while_statement
  "while" @match @match.loop)

(break_statement) @match.loop

(continue_statement) @match.loop
