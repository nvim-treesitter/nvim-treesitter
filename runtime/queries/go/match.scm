[
  (expression_switch_statement)
  (type_switch_statement)
  (select_statement)
] @match.scope.case

(expression_case
  "case" @match.case)

(type_case
  "case" @match.case)

(communication_case
  "case" @match.case)

(default_case
  "default" @match.case)
