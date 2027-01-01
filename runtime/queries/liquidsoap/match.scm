[
  (if)
  (block)
  (try)
  (if_def)
] @match.scope

[
  (for)
  (while)
] @match.scope.loop

[
  (def)
  (anonymous_function)
] @match.scope.function

[
  "if"
  "elsif"
  "else"
  "if_end"
  "begin"
  "block_end"
  "try"
  "catch"
  "for"
  "for_end"
  "while"
  "while_end"
  "def"
  "def_end"
  "%ifdef"
  "%else"
  "%endif"
] @match
