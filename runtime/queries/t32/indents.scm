(block) @indent

(block
  ")" @outdent .)

; a condition is followed by a block (which is not indented) or by a single command
([
  (if_block
    (_) @indent)
  (elif_block
    (_) @indent)
  (else_block
    (_) @indent)
]
  (#not-kind-eq? @indent "block" "elif_block" "else_block" "comment")
  (#set! scope "header"))

[
  (while_block
    (command_expression))
  (repeat_block
    (command_expression))
  (comment)
] @opaque
