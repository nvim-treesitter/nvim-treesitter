(match_expression) @match.scope.case

(case_clause
  "case" @match.case)

; Only without brackets
(_
  [
    "if"
    "while"
    "for"
    "try"
    "match"
    "def"
    "class"
    "object"
    "trait"
    "enum"
  ] @match
  (end_marker) @match) @match.scope

(if_expression
  "else" @match
  (end_marker))
