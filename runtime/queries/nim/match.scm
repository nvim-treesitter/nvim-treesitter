[
  (if)
  (when)
  (case)
  (try)
] @match.scope

[
  (for)
  (while)
] @match.scope.loop

(if
  "if" @match)

(when
  "when" @match)

(case
  "case" @match)

(of_branch
  "of" @match)

(elif_branch
  "elif" @match)

(else_branch
  "else" @match)

(for
  "for" @match @match.loop)

(while
  "while" @match @match.loop)

(try
  "try" @match)

(except_branch
  "except" @match)

(finally_branch
  "finally" @match)

(break_statement
  "break" @match.loop)

(continue_statement
  "continue" @match.loop)
