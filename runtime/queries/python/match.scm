[
  (if_statement)
  (try_statement)
  (match_statement)
] @match.scope

[
  (for_statement)
  (while_statement)
] @match.scope.loop

(if_statement
  "if" @match)

(elif_clause
  "elif" @match)

(else_clause
  "else" @match)

(for_statement
  "for" @match @match.loop)

(while_statement
  "while" @match @match.loop)

(try_statement
  "try" @match)

(except_clause
  "except" @match)

(finally_clause
  "finally" @match)

(match_statement
  "match" @match)

(case_clause
  "case" @match)

(break_statement) @match.loop

(continue_statement) @match.loop

(for_statement
  (else_clause
    "else" @match.loop))

(while_statement
  (else_clause
    "else" @match.loop))
