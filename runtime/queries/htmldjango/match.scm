[
  (paired_statement)
  (paired_comment)
] @match.scope

(paired_statement
  (tag_name) @match)

(branch_statement
  (tag_name) @match)

(paired_comment
  [
    "comment"
    "endcomment"
  ] @match)
