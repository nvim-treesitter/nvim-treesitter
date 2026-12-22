[
  (array_literal)
  (array_type)
  (assignment)
  (call_expression)
  (class_body)
  (computed_getter)
  (computed_property)
  (computed_setter)
  (control_transfer_statement)
  (deinit_declaration)
  (dictionary_literal)
  (dictionary_type)
  (didset_clause)
  (do_statement)
  (enum_class_body)
  (for_statement)
  (function_declaration)
  (guard_statement)
  (if_statement)
  (init_declaration)
  (lambda_literal)
  (protocol_body)
  (repeat_while_statement)
  (subscript_declaration)
  (switch_statement)
  (tuple_expression)
  (tuple_type)
  (type_parameters)
  (value_arguments)
  (while_statement)
  (willset_clause)
  (willset_didset_block)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(type_parameters
  ">" @outdent)

; @attribute(...)
(modifiers
  (attribute) @indent)

; `else if` is not nested
(if_statement
  (if_statement) @outdent)

; the cases of a switch are not indented
(switch_entry
  .
  _ @outdent)

; the declaration after an attribute on its own line
(function_declaration
  (modifiers
    .
    (attribute)
    (_) @outdent))

(function_declaration
  (modifiers
    .
    (attribute))
  .
  _ @outdent
  (#not-kind-eq? @outdent "type_parameters" "parameter"))

(init_declaration
  (modifiers
    .
    (attribute)
    (_) @outdent))

(init_declaration
  (modifiers)
  .
  "init" @outdent)

; methods chained onto a multi-line block or argument list line up with its first line
(navigation_expression
  target: (_) @_target
  suffix: (_) @outdent
  (#lua-match? @_target "^[^\n]*[{([][ \t]*\n"))

(navigation_expression
  target: (_) @_target
  suffix: (_) @outdent
  (#lua-match? @_target "^[^\n]*{[^\n{}]* in[ \t]*\n"))

[
  (comment)
  (directive)
  (multiline_comment)
  (multi_line_string_literal)
  (raw_str_part)
] @opaque

(ERROR
  [
    "<"
    "("
    "["
    "{"
  ] @indent @extend)
