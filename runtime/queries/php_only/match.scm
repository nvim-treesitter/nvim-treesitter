[
  (if_statement)
  (heredoc)
] @match.scope

[
  (for_statement)
  (foreach_statement)
  (while_statement)
] @match.scope.loop

(switch_statement) @match.scope.case

; Only without brackets
(if_statement
  "if" @match
  "endif" @match)

(else_if_clause
  "elseif" @match
  (colon_block))

(else_clause
  "else" @match
  (colon_block))

(for_statement
  "for" @match @match.loop
  "endfor" @match @match.loop)

(foreach_statement
  "foreach" @match @match.loop
  "endforeach" @match @match.loop)

(while_statement
  "while" @match @match.loop
  "endwhile" @match @match.loop)

(switch_statement
  "switch" @match @match.case
  (switch_block
    "endswitch" @match @match.case))

[
  (heredoc_start)
  (heredoc_end)
] @match

(case_statement
  "case" @match.case)

(default_statement
  "default" @match.case)

(break_statement
  "break" @match.loop)

(continue_statement
  "continue" @match.loop)
