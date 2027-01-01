[
  (if_statement)
  (do_statement)
] @match.scope

[
  (while_statement)
  (for_statement)
  (repeat_statement)
] @match.scope.loop

[
  (function_declaration)
  (function_definition)
] @match.scope.function

(if_statement
  [
    "if"
    "end"
  ] @match)

(elseif_statement
  "elseif" @match)

(else_statement
  "else" @match)

[
  "for"
  "while"
  "repeat"
  "until"
] @match @match.loop

"function" @match @match.function

(for_statement
  "end" @match @match.loop)

(while_statement
  "end" @match @match.loop)

(do_statement
  [
    "do"
    "end"
  ] @match)

(function_declaration
  "end" @match @match.function)

(function_definition
  "end" @match @match.function)

(while_statement
  "do" @match.loop)

(for_statement
  "do" @match.loop)

(break_statement) @match.loop

(continue_statement) @match.loop

"return" @match.function
