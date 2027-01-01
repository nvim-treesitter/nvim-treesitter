; inherits: go

(element
  (tag_start) @match
  (tag_end) @match) @match.scope

(component_switch_statement) @match.scope.case

(component_switch_expression_case
  "case" @match.case)

(component_switch_default_case
  "default" @match.case)
