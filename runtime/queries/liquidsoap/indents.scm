[
  "%ifdef"
  "%ifndef"
  "%ifencoder"
  "%ifnencoder"
  "%ifversion"
  "%else"
  "%endif"
  "%argsof"
  "%include"
] @indent.zero

[
  "if"
  "def"
  "let"
  "for"
  "while"
  "try"
  "{"
  "["
  "("
] @indent

(ERROR
  "def") @indent

[
  "then"
  "do"
  "else"
  "elsif"
  "catch"
] @outdent

[
  "def_end"
  "if_end"
  "block_end"
  "for_end"
  "while_end"
  "try_end"
  "}"
  "]"
  ")"
] @outdent

(comment) @opaque
