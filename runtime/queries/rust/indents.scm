[
  (arguments)
  (array_expression)
  (binary_expression)
  (block)
  (declaration_list)
  (enum_variant_list)
  (field_expression)
  (field_declaration_list)
  (field_initializer_list)
  (macro_definition)
  (match_block)
  (ordered_field_declaration_list)
  (parameters)
  (struct_pattern)
  (token_repetition)
  (token_tree)
  (tuple_expression)
  (tuple_pattern)
  (tuple_struct_pattern)
  (tuple_type)
  (use_list)
  (where_clause)
] @indent

; method chains: the call includes the arguments of the last method, and another method can follow
(call_expression
  function: (field_expression)) @indent @extend

; a new predicate can follow the last one
(where_clause) @extend

[
  ")"
  "]"
  "}"
] @outdent

; values on the line after their header
([
  (let_declaration
    value: (_) @indent)
  (const_item
    value: (_) @indent)
  (static_item
    value: (_) @indent)
]
  (#not-kind-eq? @indent "string_literal" "raw_string_literal")
  (#set! scope "header"))

; (but not the brace on its own line after a long condition)
(let_declaration
  value: [
    (if_expression
      consequence: (block
        .
        "{" @outdent))
    (match_expression
      body: (match_block
        .
        "{" @outdent))
  ])

(assignment_expression
  right: (_) @indent
  (#not-kind-eq? @indent "string_literal" "raw_string_literal")
  (#set! scope "header"))

(match_arm
  value: (_) @indent
  (#not-kind-eq? @indent "block")
  (#set! scope "header"))

; a string continued with a backslash
(string_literal
  (escape_sequence)) @indent

[
  (line_comment)
  (block_comment)
  (string_literal)
  (raw_string_literal)
] @opaque

(ERROR
  [
    "("
    "["
    "{"
  ] @indent @extend)

; The body of a macro rule is not always valid Rust
(macro_rule
  (token_tree) @indent.no-injection)
