[
  (array)
  (case_item)
  (case_statement)
  (command_substitution)
  (compound_statement)
  (do_group)
  (for_statement)
  (function_definition)
  (if_statement)
  (subshell)
  (while_statement)
] @indent

[
  "fi"
  "done"
  "esac"
  "}"
  ")"
  "then"
  "do"
  (elif_clause)
  (else_clause)
] @outdent

; the text of heredocs and strings, but not commands inside a string
[
  (ansi_c_string)
  (heredoc_redirect)
  (raw_string)
] @opaque

((string) @opaque
  (#not-lua-match? @opaque "[`(]"))

(string_content) @opaque @indent.zero
