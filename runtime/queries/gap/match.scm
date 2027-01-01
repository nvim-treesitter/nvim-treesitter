(if_statement) @match.scope

[
  (for_statement)
  (while_statement)
  (repeat_statement)
] @match.scope.loop

(function) @match.scope.function

[
  "if"
  "elif"
  "else"
  "fi"
] @match

[
  "function"
  "end"
] @match @match.function

[
  "for"
  "while"
  "od"
  "repeat"
  "until"
] @match @match.loop

(for_statement
  "do" @match.loop)

(while_statement
  "do" @match.loop)

(break_statement) @match.loop

(continue_statement) @match.loop

(return_statement
  "return" @match.function)
