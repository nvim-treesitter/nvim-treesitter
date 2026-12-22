[
  (arguments)
  (do_statement)
  (dot_index_expression)
  (field)
  (for_statement)
  (function_declaration)
  (function_definition)
  (if_statement)
  (method_index_expression)
  (parenthesized_expression)
  (repeat_statement)
  (return_statement)
  (table_constructor)
  (while_statement)
] @indent

; (the text of a string over several lines is not indented)
((assignment_statement
  (expression_list
    value: (_) @_value)) @indent
  (#not-kind-eq? @_value "string"))

((assignment_statement
  (expression_list
    value: (string) @_value)) @indent
  (#not-lua-match? @_value "\n"))

; method chains: the call includes the arguments of the last method
(function_call
  name: [
    (dot_index_expression)
    (method_index_expression)
  ]) @indent

; operators over several lines (a statement is already indented after its first line)
(arguments
  (binary_expression) @indent)

; an operand with a different operator is indented further (without the field "operator", which the
; luau parser does not have)
((binary_expression
  left: (binary_expression
    left: (_)
    _ @_inner
    right: (_)) @indent.always
  _ @_outer
  right: (_))
  (#not-kind-eq? @_inner "comment")
  (#not-kind-eq? @_outer "comment")
  (#not-eq? @_inner @_outer))

((binary_expression
  left: (_)
  _ @_outer
  right: (binary_expression
    left: (_)
    _ @_inner
    right: (_)) @indent.always)
  (#not-kind-eq? @_inner "comment")
  (#not-kind-eq? @_outer "comment")
  (#not-eq? @_inner @_outer))

[
  "end"
  "until"
  "then"
  "elseif"
  "else"
  "}"
  ")"
] @outdent

(for_statement
  "do" @outdent)

(while_statement
  "do" @outdent)

[
  (comment)
  (string)
] @opaque

; unfinished code
(ERROR
  [
    "function"
    "if"
    "elseif"
    "then"
    "else"
    "for"
    "in"
    "while"
    "do"
    "repeat"
    "="
    "{"
    "("
    (parameters)
  ] @indent @extend)

(ERROR
  [
    (else_statement
      "else" @indent @extend)
    (elseif_statement
      "then" @indent @extend)
  ])
