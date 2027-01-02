[
  (accessor_list)
  (argument_list)
  (attribute_argument_list)
  (block)
  (bracketed_argument_list)
  (bracketed_parameter_list)
  (declaration_list)
  (enum_member_declaration_list)
  (initializer_expression)
  (member_access_expression)
  (parameter_list)
  (switch_body)
  (switch_expression)
  (switch_section)
  (type_parameter_list)
] @indent

; method chains: the invocation includes the arguments of the last method
(invocation_expression
  function: (member_access_expression)) @indent

[
  ")"
  "]"
  "}"
] @outdent

; a brace on its own line is not indented
[
  (switch_expression
    "{" @outdent)
  (lambda_expression
    body: (block
      .
      "{" @outdent))
  (anonymous_method_expression
    (block
      .
      "{" @outdent))
]

[
  (comment)
  (interpolated_string_expression)
  (raw_string_literal)
  (verbatim_string_literal)
] @opaque

; unfinished code
(ERROR
  [
    "("
    "["
    "{"
  ] @indent @extend)
