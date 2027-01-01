[
  (function_body)
  (procedure_body)
  (block)
  (case)
  (transaction)
] @match.scope

(function_body
  [
    (keyword_begin)
    (keyword_end)
  ] @match)

(procedure_body
  [
    (keyword_begin)
    (keyword_end)
  ] @match)

(block
  [
    (keyword_begin)
    (keyword_end)
  ] @match)

(case
  [
    (keyword_case)
    (keyword_when)
    (keyword_else)
    (keyword_end)
  ] @match)

(transaction
  [
    (keyword_begin)
    (keyword_commit)
    (keyword_rollback)
  ] @match)
