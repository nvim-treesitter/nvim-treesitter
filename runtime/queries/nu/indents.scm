; Forked from https://github.com/nushell/tree-sitter-nu
; Copyright (c) 2019 - 2022 The Nushell Project Developers
; Licensed under the MIT license.
[
  (block)
  (ctrl_match)
  (expr_parenthesized)
  (parameter_bracks)
  (val_closure)
  (val_list)
  (val_record)
  (val_table)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque
