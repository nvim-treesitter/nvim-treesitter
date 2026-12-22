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
  (def)
  (if)
  (for)
  (while)
  (try)
  (block)
  (simple_fun)
  (record)
  (record_type)
  (list)
  (tuple)
  (parens)
  (arglist)
  (app)
  (method_app)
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
