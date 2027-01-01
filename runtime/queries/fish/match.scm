[
  (if_statement)
  (switch_statement)
  (begin_statement)
] @match.scope

[
  (for_statement)
  (while_statement)
] @match.scope.loop

(function_definition) @match.scope.function

[
  "if"
  "switch"
  "case"
  "begin"
  "end"
] @match

"function" @match @match.function

[
  "for"
  "while"
] @match @match.loop

(else_if_clause
  "else" @match)

(else_clause
  "else" @match)

(break) @match.loop

(continue) @match.loop

(return
  "return" @match.function)

(for_statement
  "end" @match.loop)

(while_statement
  "end" @match.loop)

(function_definition
  "end" @match.function)
