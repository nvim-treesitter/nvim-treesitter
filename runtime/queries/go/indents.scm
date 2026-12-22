[
  (argument_list)
  (block)
  (communication_case)
  (const_declaration)
  (default_case)
  (expression_case)
  (field_declaration_list)
  (import_spec_list)
  (interface_type)
  (literal_value)
  (parameter_list)
  (type_case)
  (type_declaration)
  (var_spec_list)
] @indent

; (the cases of a switch are not indented, so its closing brace is not outdented)
([
  ")"
  "]"
  "}"
] @outdent
  (#not-has-parent? @outdent expression_switch_statement type_switch_statement select_statement))

[
  (comment)
  (raw_string_literal)
] @opaque

(ERROR
  [
    "("
    "{"
  ] @indent @extend)
