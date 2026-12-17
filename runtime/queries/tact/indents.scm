; indent.begin       ; indent children when matching this node
; ------------
[
  ; (..., ...)
  (parameter_list)
  (argument_list)
  ; {..., ...}
  (instance_argument_list)
  (destruct_bind_list)
  ; {...; ...}
  (message_body)
  (struct_body)
  (contract_body)
  (trait_body)
  (function_body)
  (block_statement)
  (asm_function_body)
  ; misc.
  (binary_expression)
  (ternary_expression)
  (return_statement)
  (static_call_expression)
  (method_call_expression)
] @indent

; indent.branch      ; dedent itself when matching this node
; -------------
[
  "}"
  ")"
  ">"
] @outdent

; indent.auto        ; behaves like 'autoindent' buffer option
; -----------
[
  (comment)
  (ERROR)
] @opaque

; indent.align       ; behaves like python aligned/hanging indent
; indent.dedent      ; dedent children when matching this node
; indent.ignore      ; do not indent in this node
; indent.zero        ; sets this node at position 0 (no indent)
