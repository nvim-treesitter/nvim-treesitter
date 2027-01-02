[
  (annotation_argument_list)
  (annotation_type_body)
  (argument_list)
  (array_initializer)
  (assert_statement)
  (block)
  (class_body)
  (constructor_body)
  (element_value_array_initializer)
  (enum_body)
  (expression_statement)
  (formal_parameters)
  (interface_body)
  (module_body)
  (parenthesized_expression)
  (resource_specification)
  (return_statement)
  (switch_block)
  (switch_block_statement_group)
  (throw_statement)
  (type_parameters)
  (variable_declarator)
  (yield_statement)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; several labels of the same statements
(switch_block_statement_group
  (switch_label)
  (switch_label) @outdent)

; The header of a declaration or statement can be on several lines: these are indented, but the body
; is not indented further.
(class_declaration
  [
    interfaces: (_)
    permits: (_)
    superclass: (_)
  ] @indent
  (#set! scope "header"))

(enum_declaration
  interfaces: (_) @indent
  (#set! scope "header"))

(interface_declaration
  [
    (extends_interfaces)
    permits: (_)
  ] @indent
  (#set! scope "header"))

(record_declaration
  interfaces: (_) @indent
  (#set! scope "header"))

(constructor_declaration
  (throws) @indent
  (#set! scope "header"))

(method_declaration
  (throws) @indent
  (#set! scope "header"))

(method_declaration
  type_parameters: (_)
  type: (_) @indent
  parameters: (_) @indent
  (#set! scope "header"))

(for_statement
  [
    condition: (_)
    init: (_)
    update: (_)
  ] @indent
  (#set! scope "header"))

(enhanced_for_statement
  value: (_) @indent
  (#set! scope "header"))

(catch_formal_parameter) @indent

; bodies without braces
(if_statement
  consequence: (_) @indent
  (#not-kind-eq? @indent "block")
  (#set! scope "header"))

(if_statement
  alternative: (_) @indent
  (#not-kind-eq? @indent "block" "if_statement")
  (#set! scope "header"))

(for_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block")
  (#set! scope "header"))

(enhanced_for_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block")
  (#set! scope "header"))

(while_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block")
  (#set! scope "header"))

(do_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block")
  (#set! scope "header"))

(lambda_expression
  body: (_) @indent
  (#not-kind-eq? @indent "block")
  (#set! scope "header"))

(switch_rule
  (_) @indent
  (#not-kind-eq? @indent "block" "switch_label")
  (#set! scope "header"))

; expressions over several lines (a statement is already indented after its first line)
(argument_list
  [
    (binary_expression)
    (method_invocation)
    (ternary_expression)
  ] @indent)

[
  (block_comment)
  (line_comment)
] @opaque

; text blocks
((string_literal) @opaque
  (#lua-match? @opaque "^\"\"\""))

(ERROR
  [
    "("
    "="
    "{"
  ] @indent @extend)
