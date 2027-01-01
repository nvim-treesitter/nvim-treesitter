[
  (if_statement)
  (case_statement)
] @match.scope

[
  (for_statement)
  (c_style_for_statement)
  (select_statement)
  (repeat_statement)
  (while_statement)
] @match.scope.loop

[
  "if"
  "elif"
  "else"
  "fi"
  "case"
  "esac"
] @match

[
  "for"
  "foreach"
  "select"
  "repeat"
  "while"
  "until"
  "done"
] @match @match.loop

(do_group
  "do" @match.loop)

((command_name) @match.loop
  (#any-of? @match.loop "break" "continue"))

(heredoc_redirect
  (heredoc_start) @match
  (heredoc_end) @match) @match.scope
