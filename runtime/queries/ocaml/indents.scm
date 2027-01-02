; format-ignore
[
  (let_binding)                 ; let = ...
  (type_binding)

  (external)
  (record_declaration)          ; { foo: bar ... }
  (structure)                   ; struct ... end
  (signature)                   ; sig ... end
  (value_specification)         ; val x: bar

  (do_clause)                   ; do ... done
  (match_case)

  (field_expression)
  (application_expression)
  (parenthesized_expression)    ; ( ... )
  (record_expression)           ; { foo = bar ... }
  (list_expression)             ; [...;...]
  (try_expression)              ; try ... with
] @indent

(if_expression
  condition: (_) @indent)

(then_clause) @indent

((else_clause
  (_) @_not_if) @indent
  (#not-kind-eq? @_not_if "if_expression"))

; the cases of `try ... with` are not indented
(try_expression
  "with" @outdent
  [
    (match_case) @outdent
    (match_case
      [
        (parenthesized_expression)
        (list_expression)
      ] @outdent)
  ])

[
  "}"
  "]"
  ")"
  "done"
  "end"
] @outdent

[
  (string)
  (comment)
] @opaque

; unfinished code
(_
  (ERROR) @indent @extend)

(ERROR
  "|" @indent @extend)
