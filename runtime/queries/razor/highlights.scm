; c_sharp queries without `(file_scoped_namespace_declaration)`, `"assembly"`, and `"module"`, which
; the razor grammar does not include; use `; inherits: c_sharp` instead if this changes
[
  (identifier)
  (preproc_arg)
] @variable

((preproc_arg) @constant.macro
  (#lua-match? @constant.macro "^[_A-Z][_A-Z0-9]*$"))

(preproc_define
  (preproc_arg) @constant.macro)

(preproc_undef
  (preproc_arg) @constant.macro)

((identifier) @variable.parameter.builtin
  (#eq? @variable.parameter.builtin "value")
  (#has-ancestor? @variable.parameter.builtin accessor_declaration))

(method_declaration
  name: (identifier) @function.method)

(local_function_statement
  name: (identifier) @function)

(method_declaration
  returns: [
    (identifier) @type
    (generic_name
      (identifier) @type)
  ])

(event_declaration
  type: (identifier) @type)

(event_declaration
  name: (identifier) @variable.member)

(event_field_declaration
  (variable_declaration
    (variable_declarator
      name: (identifier) @variable.member)))

(declaration_pattern
  type: (identifier) @type)

(recursive_pattern
  type: (identifier) @type)

(subpattern
  .
  (identifier) @variable.member
  .
  ":")

(local_function_statement
  type: (identifier) @type)

(member_access_expression
  name: (identifier) @variable.member)

(member_binding_expression
  name: (identifier) @variable.member)

(invocation_expression
  (member_access_expression
    name: (identifier) @function.method.call))

(invocation_expression
  function: (member_binding_expression
    name: (identifier) @function.method.call))

(qualified_name
  name: (identifier) @type)

(qualified_name
  qualifier: [
    (identifier) @module
    (qualified_name
      name: (identifier) @module)
  ])

(namespace_declaration
  name: [
    (identifier) @module
    (qualified_name
      name: (identifier) @module)
  ])

(qualified_name
  name: (generic_name
    (identifier) @type))

(invocation_expression
  function: (member_binding_expression
    name: (generic_name
      (identifier) @function.method.call)))

(invocation_expression
  (identifier) @function.method.call)

(field_declaration
  (variable_declaration
    (variable_declarator
      (identifier) @variable.member)))

(initializer_expression
  (assignment_expression
    left: (identifier) @variable.member))

(with_initializer
  .
  (identifier) @variable.member)

(anonymous_object_creation_expression
  (identifier) @variable.member
  .
  "=")

(tuple_element
  name: (identifier) @variable.member)

(argument
  name: (identifier) @variable.parameter)

(tuple_expression
  (argument
    name: (identifier) @variable.member))

(parameter
  name: (identifier) @variable.parameter)

(parameter
  (modifier) @keyword.modifier)

(parameter_list
  name: (identifier) @variable.parameter)

(bracketed_parameter_list
  name: (identifier) @variable.parameter)

(implicit_parameter) @variable.parameter

(parameter_list
  (parameter
    type: (identifier) @type))

(integer_literal) @number

(real_literal) @number.float

(null_literal) @constant.builtin

(calling_convention
  [
    (identifier)
    "Cdecl"
    "Stdcall"
    "Thiscall"
    "Fastcall"
  ] @attribute.builtin)

(character_literal) @character

[
  (string_literal)
  (raw_string_literal)
  (verbatim_string_literal)
  (interpolated_string_expression)
] @string

(escape_sequence) @string.escape

[
  "true"
  "false"
] @boolean

(predefined_type) @type.builtin

(implicit_type) @keyword

(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))

(documentation_comment) @comment.documentation @spell

; `using` names a namespace, `using static` and the target of an alias a type
(using_directive
  "using"
  .
  [
    (identifier) @module
    (qualified_name
      name: (identifier) @module)
  ])

(using_directive
  "static"
  [
    (identifier) @type
    (qualified_name
      name: (identifier) @type)
  ])

(using_directive
  name: (identifier) @type.definition)

(using_directive
  "="
  .
  [
    (identifier) @type
    (generic_name
      (identifier) @type)
  ])

(property_declaration
  name: (identifier) @variable.member)

(property_declaration
  type: (identifier) @type)

(nullable_type
  type: (identifier) @type)

(array_type
  type: (identifier) @type)

(ref_type
  type: (identifier) @type)

(pointer_type
  type: (identifier) @type)

(catch_declaration
  type: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(class_declaration
  name: (identifier) @type)

(record_declaration
  name: (identifier) @type)

(struct_declaration
  name: (identifier) @type)

(union_declaration
  name: (identifier) @type)

(union_case_list
  (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(delegate_declaration
  name: (identifier) @type)

(enum_member_declaration
  name: (identifier) @constant)

(operator_declaration
  type: (identifier) @type)

(conversion_operator_declaration
  type: (identifier) @type)

(explicit_interface_specifier
  [
    (identifier) @type
    (generic_name
      (identifier) @type)
  ])

(explicit_interface_specifier
  (identifier) @type)

(primary_constructor_base_type
  type: (identifier) @type)

[
  "this"
  "base"
] @variable.builtin

(constructor_declaration
  name: (identifier) @constructor)

(destructor_declaration
  name: (identifier) @function.method)

(constructor_initializer
  "base" @constructor)

(variable_declaration
  (identifier) @type)

(object_creation_expression
  (identifier) @type)

; Generic Types.
(typeof_expression
  (generic_name
    (identifier) @type))

(type_argument_list
  (generic_name
    (identifier) @type))

(base_list
  (generic_name
    (identifier) @type))

(type_parameter_constraint
  [
    (identifier) @type
    (type
      (generic_name
        (identifier) @type))
  ])

(object_creation_expression
  (generic_name
    (identifier) @type))

(property_declaration
  (generic_name
    (identifier) @type))

(_
  type: (generic_name
    (identifier) @type))

; Generic Method invocation with generic type
(invocation_expression
  function: (generic_name
    .
    (identifier) @function.method.call))

(invocation_expression
  (member_access_expression
    (generic_name
      (identifier) @function.method.call)))

(base_list
  (identifier) @type)

(type_argument_list
  (identifier) @type)

(type_parameter_list
  (type_parameter) @type)

(type_parameter
  name: (identifier) @type)

(type_parameter_constraints_clause
  "where"
  .
  (identifier) @type)

(attribute
  name: (identifier) @attribute)

(attribute
  name: (qualified_name
    name: (identifier) @attribute))

(attribute_argument
  name: (identifier) @variable.parameter)

(attribute_argument
  name: (identifier) @property
  .
  "=")

(foreach_statement
  type: (identifier) @type)

(goto_statement
  (identifier) @label)

(labeled_statement
  (identifier) @label)

(tuple_element
  type: (identifier) @type)

(tuple_expression
  (argument
    (declaration_expression
      type: (identifier) @type)))

(cast_expression
  type: (identifier) @type)

(lambda_expression
  type: (identifier) @type)

(lambda_expression
  (modifier) @keyword.modifier)

(as_expression
  right: (identifier) @type)

(typeof_expression
  (identifier) @type)

[
  "if"
  "else"
  "switch"
  "case"
  "when"
] @keyword.conditional

[
  "while"
  "for"
  "do"
  "continue"
  "foreach"
  "in"
  "break"
] @keyword.repeat

[
  "try"
  "catch"
  "throw"
  "finally"
] @keyword.exception

[
  "+"
  "?"
  ":"
  "++"
  "-"
  "--"
  "&"
  "&&"
  "|"
  "||"
  "!"
  "!="
  "=="
  "*"
  "/"
  "%"
  "<"
  "<="
  ">"
  ">="
  "="
  "-="
  "+="
  "*="
  "/="
  "%="
  "^"
  "^="
  "&="
  "|="
  "~"
  ">>"
  ">>>"
  "<<"
  "<<="
  ">>="
  ">>>="
  "??"
  "??="
  ".."
] @operator

(discard) @character.special

[
  ";"
  "."
  ","
  ":"
  "::"
  "=>"
  "->"
] @punctuation.delimiter

(conditional_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

(conditional_access_expression
  "?" @punctuation.delimiter)

[
  "["
  "]"
  "{"
  "}"
  "("
  ")"
] @punctuation.bracket

(interpolation_brace) @punctuation.special

[
  (spread_element
    ".." @punctuation.special)
  (slice_pattern
    ".." @punctuation.special)
  (destructor_declaration
    "~" @punctuation.special)
]

(type_parameter_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_argument_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(function_pointer_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

"using" @keyword.import

[
  (using_statement
    "using" @keyword)
  (local_declaration_statement
    "using" @keyword)
]

[
  "with"
  "new"
  "as"
  "typeof"
  "sizeof"
  "is"
  "and"
  "or"
  "not"
  "stackalloc"
  "__makeref"
  "__reftype"
  "__refvalue"
] @keyword.operator

(constructor_constraint
  "new" @keyword)

[
  "lock"
  "default"
  "event"
  "const"
  "get"
  "set"
  "init"
  "where"
  "allows"
  "add"
  "remove"
  "checked"
  "unchecked"
  "fixed"
  "unsafe"
  "goto"
] @keyword

(checked_expression
  [
    "checked"
    "unchecked"
  ] @keyword.operator)

; `default(int)`, but not the literal `default`
(default_expression
  "default" @keyword.operator
  .
  "(")

(switch_section
  "default" @keyword.conditional)

(goto_statement
  "default" @keyword.conditional)

(attribute_target_specifier
  _ @keyword
  .
  ":")

[
  "enum"
  "record"
  "class"
  "struct"
  "extension"
  "interface"
  "namespace"
  "delegate"
  "union"
] @keyword.type

(anonymous_method_expression
  "delegate" @keyword.function)

"operator" @keyword.function

[
  "async"
  "await"
] @keyword.coroutine

[
  "extern"
  "readonly"
  "static"
  "volatile"
  "required"
  "managed"
  "unmanaged"
  "notnull"
  "abstract"
  "private"
  "protected"
  "internal"
  "public"
  "partial"
  "sealed"
  "virtual"
  "closed"
  "safe"
  "override"
  "params"
  "out"
  "ref"
  "implicit"
  "explicit"
] @keyword.modifier

(modifier
  [
    "fixed"
    "file"
    "unsafe"
  ] @keyword.modifier)

(modifier
  "new" @keyword.modifier)

(type_parameter
  "in" @keyword.modifier)

(argument
  "in" @keyword.modifier)

(function_pointer_parameter
  "in" @keyword.modifier)

(using_directive
  [
    "global"
    "static"
    "unsafe"
  ] @keyword.import)

(extern_alias_directive
  [
    "extern"
    "alias"
  ] @keyword.import)

(extern_alias_directive
  (identifier) @module)

(alias_qualified_name
  (identifier
    "global" @module.builtin))

(scoped_type
  "scoped" @keyword.modifier)

(query_expression
  (_
    [
      "from"
      "orderby"
      "select"
      "group"
      "by"
      "equals"
      "let"
      "join"
      "on"
    ] @keyword))

(order_by_clause
  [
    "ascending"
    "descending"
  ] @keyword.modifier)

[
  (query_expression
    "into" @keyword)
  (join_into_clause
    "into" @keyword)
]

[
  "return"
  "yield"
] @keyword.return

(yield_statement
  "break" @keyword.return)

; Preprocessor directives: the `#` is a separate token preceding the directive node
"#" @keyword.directive

(_
  "#" @keyword.directive.define
  .
  [
    (preproc_define)
    (preproc_undef)
  ])

(preproc_define
  "define" @keyword.directive.define)

(preproc_undef
  "undef" @keyword.directive.define)

(preproc_if
  "if" @keyword.directive)

(preproc_endif
  "endif" @keyword.directive)

(preproc_region
  "region" @keyword.directive)

(preproc_endregion
  "endregion" @keyword.directive)

(preproc_error
  "error" @keyword.directive)

(preproc_warning
  "warning" @keyword.directive)

(shebang_directive) @keyword.directive

(preproc_error) @keyword.exception

[
  (preproc_line)
  (preproc_pragma)
  (preproc_nullable)
] @keyword.directive

(preproc_line
  "default" @keyword.directive)

(preproc_pragma
  (identifier) @constant)

(preproc_if
  condition: (identifier) @constant.macro)

; compound conditions
([
  (binary_expression
    (identifier) @constant.macro)
  (parenthesized_expression
    (identifier) @constant.macro)
  (unary_expression
    (identifier) @constant.macro)
]
  (#has-ancestor? @constant.macro preproc_if))

; Razor
[
  (razor_comment)
  (html_comment)
] @comment @spell

[
  "at_page"
  "at_model"
  "at_rendermode"
  "at_layout"
  "at_attribute"
  "at_preservewhitespace"
  "at_taghelperprefix"
] @keyword.directive

[
  "at_using"
  "at_addtaghelper"
  "at_removetaghelper"
] @keyword.import

"at_namespace" @keyword.type

[
  "at_implements"
  "at_inherits"
  "at_inject"
  "at_lock"
  "at_section"
  "at_typeparam"
] @keyword

; resource declaration
(razor_compound_using
  "at_using" @keyword)

[
  "at_if"
  "at_switch"
] @keyword.conditional

(razor_switch_default
  "default" @keyword.conditional)

[
  "at_for"
  "at_foreach"
  "at_while"
  "at_do"
  "break;"
] @keyword.repeat

"at_try" @keyword.exception

[
  "at_block"
  "at_implicit"
  "at_explicit"
  "at_colon_transition"
] @punctuation.special

; `@code` and `@functions` (two tokens), but not the `@` of `@{`
(razor_block
  .
  "at_block" @keyword
  .
  "at_block" @keyword)

"at_at_escape" @string.escape

(taghelper_wildcard) @character.special

(razor_rendermode) @constant.builtin

(razor_attribute_name) @tag.attribute

(razor_model_directive
  name: (identifier) @type)

(razor_implements_directive
  name: (identifier) @type)

(razor_inherits_directive
  name: (identifier) @type)

(razor_layout_directive
  name: (identifier) @type)

(razor_typeparam_directive
  name: (identifier) @type)

(razor_using_directive
  "at_using"
  .
  [
    (identifier) @module
    (qualified_name
      name: (identifier) @module)
  ])

(razor_using_directive
  "static" @keyword.import)

(razor_using_directive
  "static"
  [
    (identifier) @type
    (qualified_name
      name: (identifier) @type)
  ])

; alias
(razor_using_directive
  (identifier) @type.definition
  .
  "=")

(razor_using_directive
  "="
  .
  (identifier) @type)

((qualified_name
  (identifier) @module)
  (#has-ancestor? @module razor_namespace_directive))
