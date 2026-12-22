[
  (arguments)
  (array_creation_expression)
  (binary_expression)
  (case_statement)
  (compound_statement)
  (declaration_list)
  (default_statement)
  (enum_declaration_list)
  (formal_parameters)
  (match_block)
  (member_call_expression)
  (parenthesized_expression)
  (property_hook_list)
  (return_statement)
  (switch_block)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; (but not the brace on its own line in `return new class`)
(return_statement
  (object_creation_expression
    (anonymous_class
      (declaration_list
        .
        "{" @outdent))))

[
  (comment)
  (encapsed_string)
  (heredoc)
  (nowdoc)
  (string)
] @opaque

(ERROR
  [
    "("
    "["
    "{"
  ] @indent @extend)

(ERROR
  [
    "("
    "["
  ]
  .
  (_) @anchor) @align
