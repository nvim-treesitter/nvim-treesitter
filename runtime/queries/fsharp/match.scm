[
  (preproc_if)
  (if_expression)
  (begin_end_expression)
  (match_expression)
  (try_expression)
  (anon_type_defn)
] @match.scope

[
  "#if"
  "#else"
  "#endif"
  "if"
  "then"
  "elif"
  "else"
  "begin"
  "end"
] @match

(match_expression
  [
    "match"
    "with"
  ] @match)

(try_expression
  [
    "try"
    "with"
  ] @match)

(anon_type_defn
  "class" @match)
