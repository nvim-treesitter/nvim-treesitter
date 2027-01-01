(switch_statement) @match.scope.case

(switch_case
  "case" @match.case)

(switch_default
  "default" @match.case)

(xhp_expression
  (xhp_open) @match
  (xhp_close) @match) @match.scope
