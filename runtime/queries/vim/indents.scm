; blocks without an end command reach up to the end of the enclosing block or file
[
  (function_definition)
  (if_statement)
  (for_loop)
  (while_loop)
  (try_statement)
  (augroup_statement)
] @indent

[
  "endfunction"
  "endif"
  "endfor"
  "endwhile"
  "endtry"
  "elseif"
  "else"
  "catch"
  "finally"
] @outdent

; "augroup END", as opposed to the "augroup" that opens the block
(augroup_statement
  "augroup" @outdent
  .
  "END")

; the first continuation line
[
  (dictionary)
  (literal_dictionary)
  (list)
  (call_expression)
] @indent

; lines inside a statement keep their indentation: continuation lines, heredocs, the text of
; ":append", and Vim9 functions
[
  (autocmd_statement)
  (command)
  (command_statement)
  (highlight_statement)
  (let_statement)
  (map_statement)
  (menu_statement)
  (set_statement)
  (syntax_statement)
  (unknown_command)
  (user_command)
  (vim9_definition)
] @opaque

; continuation lines of the line that opens a block
(function_declaration) @opaque

(if_statement
  condition: (_) @opaque)

(elseif_clause
  condition: (_) @opaque)

(while_loop
  condition: (_) @opaque)

(for_loop
  iterable: (_) @opaque)
