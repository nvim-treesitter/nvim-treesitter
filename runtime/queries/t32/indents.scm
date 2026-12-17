[
  (block)
  (if_block)
] @indent

(block
  ")" @outdent .)

; the condition is followed by a block
(if_block
  (block)) @outdent

[
  (elif_block)
  (else_block)
] @outdent

(else_block
  (if_block) @outdent)

[
  (while_block
    (command_expression))
  (repeat_block
    (command_expression))
  (comment)
] @opaque
