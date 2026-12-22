[
  ; header
  (exposes_list)
  (module_exposes)
  (packages_list)
  (platform_exposes)
  (platform_header)
  (platform_symbol_map)
  (provides)
  (provides_list)
  (requires)
  ; definitions
  (alias_type_def)
  (annotation_type_def)
  (expect)
  (import_expr)
  (nominal_methods)
  (nominal_type_def)
  (opaque_type_def)
  (value_declaration)
  (var_declaration)
  ; expressions
  (anon_fun_expr)
  (bin_op_expr)
  (body_expression)
  (crash_expr)
  (dbg_expr)
  (early_return_expr)
  (field_access_expr)
  (function_call_pnc_expr)
  (list_expr)
  (match_branch)
  (match_expr)
  (nominal_constructor_expr)
  (nominal_record_expr)
  (parenthesized_expr)
  (record_expr)
  (record_field_expr)
  (tuple_expr)
  ; patterns
  (list_pattern)
  (nominal_constructor_pattern)
  (nominal_record_pattern)
  (paren_pattern)
  (record_pattern)
  (tag_pattern)
  (tuple_pattern)
  ; types
  (apply_type)
  (parenthesized_type)
  (record_field_type)
  (record_type)
  (static_dispatch_list)
  (tag_type)
  (tags_type)
  (tuple_type)
] @indent

; (an `else if` is an `if` inside of the `else`)
((else) @indent
  (#not-lua-match? @indent "^else[ \t]+if%s"))

; bodies without braces
((then
  then: (_) @_body) @indent
  (#not-kind-eq? @_body "body_expression")
  (#set! scope "header"))

((for_expr
  body: (_) @indent)
  (#not-kind-eq? @indent "body_expression")
  (#set! scope "header"))

[
  "]"
  "}"
  ")"
] @outdent

; unfinished code
; (a missing expression is an empty identifier)
((identifier) @extend
  (#eq? @extend ""))

(ERROR
  [
    "="
    ":"
    (fat_arrow)
    "|"
    "else"
    "expect"
    "{"
    ".{"
    "("
    ".("
    "["
  ] @indent @extend)

(ERROR
  [
    "if"
    "platform"
  ]
  .
  (_) @indent @extend .)
