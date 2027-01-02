[
  (field_declaration_list)
  (state_set)
  (state)
  (block)
  (member_decl)
] @indent

[
  "else"
  "}"
] @outdent

(call_expression) @indent

(if_statement
  condition: (_) @indent)

(if_statement
  consequence: (_) @_consequence
  (#not-kind-eq? @_consequence block)) @indent

(else_statement
  consequence: (_) @_consequence
  (#not-kind-eq? @_consequence block)) @indent

(while_statement
  body: (statement
    (_) @_body)
  (#not-kind-eq? @_body block)) @indent

(for_statement
  body: (statement
    (_) @_body)
  (#not-kind-eq? @_body block)) @indent

(init_declarator) @indent

(transition
  condition: (_) @indent)

[
  "#define"
  "#ifdef"
  "#if"
  "#else"
  "#endif"
] @indent.zero

[
  (preproc_arg)
  (string_literal)
] @opaque

(comment) @opaque
