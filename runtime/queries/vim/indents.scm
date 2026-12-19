[
  (function_definition)
  (if_statement)
  (for_loop)
  (while_loop)
  (try_statement)
] @indent

[
  "endfunction"
  "endif"
  "endfor"
  "endwhile"
  "endtry"
  (elseif_statement)
  (else_statement)
  (catch_statement)
  (finally_statement)
] @outdent

; NOTE: the lines between "augroup" statements are not children of a node and cannot be indented
; continuation lines keep their indentation
[
  (dictionnary)
  (list)
  (call_expression)
] @indent @opaque

; heredocs
(script) @opaque

; unfinished code: the last node of the line that opens a block
(ERROR
  "function"
  (function_declaration) @indent @extend)

(ERROR
  [
    "abort"
    "range"
    "dict"
    "closure"
    "try"
  ] @indent @extend)

(ERROR
  [
    "if"
    "elseif"
    "while"
  ]
  .
  (_) @indent @extend)

(ERROR
  "for"
  (_)
  "in"
  .
  (_) @indent @extend)
