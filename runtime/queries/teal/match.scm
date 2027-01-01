[
  (if_statement)
  (do_statement)
  (record_declaration)
  (interface_declaration)
  (enum_declaration)
] @match.scope

[
  (while_statement)
  (numeric_for_statement)
  (generic_for_statement)
  (repeat_statement)
] @match.scope.loop

[
  (function_statement)
  (anon_function)
] @match.scope.function

(function_statement
  "function" @match @match.function)

(anon_function
  "function" @match @match.function)

[
  "if"
  "elseif"
  "else"
  "end"
  "record"
  "interface"
  "enum"
] @match

[
  "for"
  "while"
  "repeat"
  "until"
] @match @match.loop

(do_statement
  "do" @match)

(while_body
  "do" @match.loop)

(for_body
  "do" @match.loop)

(break) @match.loop

"return" @match.function

(while_body
  "end" @match.loop)

(for_body
  "end" @match.loop)

(function_body
  "end" @match.function)
