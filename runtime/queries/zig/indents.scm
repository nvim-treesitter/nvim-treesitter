[
  (arguments)
  (asm_expression)
  (block)
  (container_field)
  (enum_declaration)
  (error_set_declaration)
  (expression_statement)
  (field_expression)
  (for_expression)
  (for_statement)
  (if_expression)
  (if_statement)
  (if_type_expression)
  (index_expression)
  (initializer_list)
  (opaque_declaration)
  (parameters)
  (parenthesized_expression)
  (struct_declaration)
  (switch_expression)
  (union_declaration)
  (variable_declaration)
  (while_expression)
  (while_statement)
] @indent

[
  ")"
  "]"
  "}"
  ";"
] @outdent

; `else` (but not the `else` case of a switch)
(else_clause
  "else" @outdent)

(for_expression
  "else" @outdent)

(if_expression
  "else" @outdent)

(if_type_expression
  "else" @outdent)

(while_expression
  "else" @outdent)

; `{` on its own line after a condition over several lines
(for_statement
  body: (block) @outdent)

(if_statement
  body: (block) @outdent)

(while_statement
  body: (block) @outdent)

; operators over several lines (a statement is already indented after its first line)
(arguments
  [
    (binary_expression)
    (catch_expression)
  ] @indent)

(field_initializer
  [
    (binary_expression)
    (catch_expression)
  ] @indent)

(initializer_list
  [
    (binary_expression)
    (catch_expression)
  ] @indent)

(switch_case
  body: [
    (binary_expression)
    (catch_expression)
  ] @indent)

; the comma after a multiline string
(arguments
  "," @outdent)

; the operands of an assembly expression are aligned with the first one
(asm_output
  .
  ":"
  .
  (asm_output_item) @anchor) @align

(asm_input
  .
  ":"
  .
  (asm_input_item) @anchor) @align

; `:` lines up with the previous one
(asm_output
  (asm_input) @indent @outdent
  (#set! scope "header"))

(asm_input
  (asm_clobbers) @indent @outdent
  (#set! scope "header"))

[
  (comment)
  (multiline_string)
] @opaque

(ERROR
  [
    "("
    "="
    "["
    "else"
    "{"
  ] @indent @extend)
