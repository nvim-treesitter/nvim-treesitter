[
  (ct_if_stmt)
  (ct_for_stmt)
  (ct_foreach_stmt)
  (ct_switch_stmt)
] @match.scope

[
  "$if"
  "$else"
  "$endif"
  "$for"
  "$endfor"
  "$foreach"
  "$endforeach"
  "$switch"
  "$case"
  "$default"
  "$endswitch"
] @match

(switch_stmt) @match.scope.case

(case_stmt
  "case" @match.case)

(default_stmt
  "default" @match.case)
