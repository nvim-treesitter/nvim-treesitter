[
  (anon_fun_expr)
  (body_expression)
  (for_expr)
  (match_branch)
] @local.scope

(argument_patterns
  (identifier_pattern
    (identifier) @local.definition))

; (argument_patterns(long_identifier)@local.definition)
(module_exposes
  (ident) @local.reference)

(import_expr
  "as"
  (module) @local.definition)

(opaque_type_def
  (apply_type
    (concrete_type) @local.definition.type))

(alias_type_def
  (apply_type
    (concrete_type) @local.definition.type))

(value_declaration
  (decl_left
    (identifier_pattern
      (identifier) @local.definition.function))
  body: (anon_fun_expr))

(value_declaration
  (decl_left
    (identifier_pattern
      (identifier) @local.definition.var)))

(identifier_pattern
  (identifier) @local.definition)

(match_branch
  pattern: (_
    (identifier_pattern
      (identifier) @local.definition)))

(var_declaration
  name: (identifier) @local.definition.var)

(for_expr
  pattern: (identifier_pattern
    (identifier) @local.definition.var))

(spread_pattern
  (identifier) @local.definition)

(identifier) @local.reference

(tag_expr
  (tag)) @local.reference
