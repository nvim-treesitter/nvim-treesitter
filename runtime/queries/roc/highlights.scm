;---Most generic types---
(module) @module

(identifier) @variable

[
  (concrete_type)
  (bound_variable)
  (literal_type_suffix)
  (record_builder_suffix)
] @type

((concrete_type) @type.builtin
  (#any-of? @type.builtin
    "Bool" "Box" "Dec" "Dict" "F32" "F64" "Hasher" "I8" "I16" "I32" "I64" "I128" "Iter" "List" "Set"
    "Str" "Stream" "Try" "U8" "U16" "U32" "U64" "U128"))

(alias_type_def
  name: [
    (apply_type
      (concrete_type) @type.definition)
    (where_alias_name
      (concrete_type) @type.definition)
  ])

(opaque_type_def
  name: (apply_type
    (concrete_type) @type.definition))

(nominal_type_def
  name: (apply_type
    (concrete_type) @type.definition))

;---annotations----
(annotation_type_def
  name: (annotation_pre_colon
    (identifier) @function)
  ":"
  .
  (function_type))

(annotation_type_def
  name: (annotation_pre_colon
    (identifier) @function)
  ":"
  .
  (where_implements
    type: (function_type)))

(static_dispatch_target
  (identifier) @function.method)

; methods that are derived by the compiler
(inferred_associated_annotation
  name: (annotation_pre_colon
    (identifier) @function.method)
  (#any-of? @function.method "is_eq" "to_hash" "parser_for" "encoder_for" "map" "map!"))

;---records----
(field_name) @variable.member

;matches the second identifier and all subsequent ones
(field_access_expr
  (identifier) @variable.member)

;highlight module members as records instead of free variables
; avoids highlighting them as out-of-scope vars
(variable_expr
  (module)
  (identifier) @variable.member)

;----comments----
(line_comment) @comment @spell

(doc_comment) @comment.documentation @spell

;-----Punctuation----
[
  (arrow)
  (fat_arrow)
  ","
  ":"
  "."
  (optional_access)
  (optional_field)
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
  ".("
  ".{"
] @punctuation.bracket

(anon_fun_expr
  "|" @punctuation.bracket)

[
  "="
  "&"
  (colon_equals)
  (double_colon)
  (default_value)
  (operator)
  (operator_identifier)
  (try_operator)
] @operator

(disjunct_pattern
  "|" @operator)

(prefixed_expression
  [
    "!"
    "*"
    "-"
    "^"
  ] @operator)

(operator
  [
    "and"
    "or"
  ] @keyword.operator)

".." @punctuation.special

[
  (wildcard_pattern)
  (inferred)
  ".*"
] @character.special

(platform_exposed_item
  "*" @character.special)

[
  "if"
  "else"
  "else if"
  "match"
] @keyword.conditional

[
  "for"
  "in"
  "while"
  (break_expr)
] @keyword.repeat

; `requires { [Model : model] for main : ... }` is not a loop
(requires_for_clause
  "for" @keyword)

"return" @keyword.return

"crash" @keyword.exception

[
  "as"
  "to"
  "var"
  "where"
] @keyword

;----headers-----
[
  "hosted"
  "packages"
  "platform"
  "requires"
  "targets"
] @keyword

[
  "app"
  "module"
  "package"
] @keyword.type

(platform_header
  "platform" @keyword.type)

[
  "import"
  "exposes"
  "exposing"
  "provides"
] @keyword.import

(import_expr
  "as" @keyword.import)

(import_file_expr
  "as" @keyword.import)

(renamed_exposed_item
  "as" @keyword.import)

(import_ident
  (identifier) @module)

(value_declaration
  pattern: (decl_left
    (identifier_pattern
      (identifier) @function))
  body: (anon_fun_expr))

; functions in the block of a type
(nominal_methods
  (annotation_type_def
    name: (annotation_pre_colon
      (identifier) @function.method)
    ":"
    .
    (function_type)))

(nominal_methods
  (annotation_type_def
    name: (annotation_pre_colon
      (identifier) @function.method)
    ":"
    .
    (where_implements
      type: (function_type))))

(nominal_methods
  (value_declaration
    pattern: (decl_left
      (identifier_pattern
        (identifier) @function.method))
    body: (anon_fun_expr)))

;----tags----
(tag_name) @constructor

(tag
  (identifier) @constructor)

; the name in `Type.(value)` and `Type.{ field: value }` is a type
(nominal_constructor_expr
  (tag
    (identifier) @type))

(nominal_constructor_pattern
  (tag
    (identifier) @type))

(nominal_record_expr
  (tag
    (identifier) @type))

(nominal_record_pattern
  (tag
    (identifier) @type))

;-----builtins----
[
  "true"
  "false"
] @boolean

(tag
  (module) @_module
  (identifier) @boolean
  (#eq? @_module "Bool")
  (#any-of? @boolean "True" "False"))

[
  "dbg"
  "expect"
] @keyword.debug

;----function invocations ----
(function_call_pnc_expr
  caller: (variable_expr
    (identifier) @function.call))

(function_call_pnc_expr
  caller: (field_access_expr
    (identifier) @function.method.call .))

(bin_op_expr
  (operator
    [
      "|>"
      "->"
    ])
  .
  (variable_expr
    (identifier) @function.call))

;----function arguments----
(argument_patterns
  (identifier_pattern
    (identifier) @variable.parameter))

(argument_patterns
  (_
    (identifier_pattern
      (identifier) @variable.parameter)))

(argument_patterns
  (_
    (_
      (identifier_pattern
        (identifier) @variable.parameter))))

(argument_patterns
  (_
    (spread_pattern
      (identifier) @variable.parameter)))

(argument_patterns
  (wildcard_pattern) @variable.parameter.builtin)

;-----consts-----
[
  (int)
  (xint)
  (number_with_suffix)
] @number

(float) @number.float

[
  (string)
  (multiline_string)
  (name)
] @string

(package_uri) @string.special.url

(package_ref
  (string) @string.special.url)

(import_file_expr
  (string) @string.special.path)

(const_pattern
  (string_pattern_capture)) @string

(char) @character

(escape_char) @string.escape

(interpolation_char
  [
    "${"
    "}"
  ] @punctuation.special)

(string_pattern_capture
  [
    "${"
    "}"
  ] @punctuation.special)
