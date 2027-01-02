[
  (compound_stmt)
  (initializer_list)
  (implies_body)
  (struct_body)
  (bitstruct_body)
  (enum_body)
  (interface_body)
  (switch_body)
  (ct_if_stmt)
  (ct_for_stmt)
  (ct_foreach_stmt)
  (ct_switch_stmt)
  ; statements
  (expr_stmt)
  (declaration_stmt)
  (return_stmt)
  (global_declaration)
  (faultdef_declaration)
  ; lists in parentheses
  (func_param_list)
  (macro_param_list)
  (enum_param_list)
  (attribute_param_list)
  (call_arg_list)
  (paren_cond)
  (for_cond)
  (foreach_cond)
  (paren_expr)
] @indent

; the statements of a case
[
  (case_stmt)
  (default_stmt)
  (ct_case_stmt)
] @indent @extend

[
  ")"
  "}"
  "$endfor"
  "$endforeach"
  "$endswitch"
  "$endif"
  "$else"
] @outdent

([
  (func_param_list)
  (macro_param_list)
  (enum_param_list)
  (attribute_param_list)
  (call_arg_list)
  (paren_cond)
  (for_cond)
  (foreach_cond)
  (paren_expr)
]
  "("
  .
  (_) @anchor) @align

[
  (block_comment)
  (doc_comment)
  (raw_string_literal)
  (bytes_literal)
  (string_literal)
] @opaque
