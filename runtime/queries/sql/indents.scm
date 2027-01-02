[
  (case)
  (column_definitions)
  (cte)
  (insert)
  (select)
  (subquery)
  (when_clause)
] @indent

(block
  (keyword_begin)) @indent

[
  (column_definitions
    ")" @outdent)
  (subquery
    ")" @outdent)
  (cte
    ")" @outdent)
]

[
  (keyword_end)
  (keyword_values)
  (keyword_into)
] @outdent
