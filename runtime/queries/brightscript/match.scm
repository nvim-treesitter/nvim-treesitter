[
  (multi_line_if)
  (try_statement)
  (conditional_compl)
] @match.scope

[
  (for_statement)
  (while_statement)
] @match.scope.loop

[
  (sub_statement)
  (function_statement)
] @match.scope.function

[
  (if_start)
  (else_if)
  (else)
  (end_if)
  (conditional_compl_end_if)
  (for_start)
  (end_for)
  (while_start)
  (end_while)
  (try_start)
  (try_catch)
  (end_try)
] @match

[
  (sub_start)
  (end_sub)
  (function_start)
  (end_function)
] @match @match.function

(return_statement
  (return) @match.function)
