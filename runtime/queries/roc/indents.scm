; (value_declaration(expr_body(anon_fun_expr)))@indent.ignore
[
  (match_expr)
  (match_branch)
  (record_expr)
  (anon_fun_expr)
  (list_expr)
  (parenthesized_expr)
  (function_call_pnc_expr)
  (tuple_expr)
  "import"
  (module_exposes)
  (exposing)
  ;patterns
  (record_pattern)
  (tuple_pattern)
  (list_pattern)
  (opaque_type_def)
  (nominal_type_def)
  ;types
  (record_type)
  (tags_type)
  "{"
  "("
  "["
] @indent

(expr_body) @indent

(ERROR
  "=") @indent

(then) @indent

(else) @indent

[
  ; result:(_)
  "]"
  "}"
  ")"
] @outdent
