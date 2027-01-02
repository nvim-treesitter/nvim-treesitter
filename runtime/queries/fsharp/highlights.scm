[
  (line_comment)
  (block_comment)
] @comment @spell

(xml_doc) @comment.documentation @spell

(const
  [
    (_) @constant
    (unit) @constant.builtin
  ])

(primary_constr_args
  (_) @variable.parameter)

(class_as_reference
  (_) @variable.parameter.builtin)

(type_name
  type_name: (_) @type.definition)

[
  (_type)
  (atomic_type)
] @type

(member_signature
  .
  (identifier) @function.method)

(member_signature
  (curried_spec
    (arguments_spec
      (argument_spec
        (argument_name_spec
          "?"? @punctuation.special
          name: (_) @variable.parameter)))))

(union_type_case
  (identifier) @constructor)

(enum_type_case
  (identifier) @constant)

; Names bound in the pattern of a match rule
(rule
  pattern: (_) @variable)

; Cases without arguments, but not values (`let Pi = 3.14`) or typed parameters
((identifier_pattern
  .
  (_) @constructor .) @_pattern
  (#lua-match? @constructor "^%u")
  (#not-has-parent? @_pattern value_declaration_left typed_pattern))

(field_pattern
  .
  (long_identifier) @variable.member)

(identifier_pattern
  .
  (_) @constructor
  .
  (_) @variable)

(wildcard_pattern) @character.special

(optional_pattern
  "?" @punctuation.special)

(import_decl
  .
  (_) @module)

(named_module
  name: (_) @module)

(namespace
  name: (_) @module)

(module_defn
  (identifier) @module)

(ce_expression
  .
  (_) @constant.macro)

(field_initializer
  field: (_) @variable.member)

(record_fields
  (record_field
    .
    (identifier) @variable.member))

(value_declaration_left
  .
  (_) @variable)

(value_declaration_left
  .
  (access_modifier)
  .
  (_) @variable)

; Values with a function type or a lambda
((value_declaration_left
  (identifier_pattern) @function)
  .
  _
  .
  _ @_type_or_value
  (#kind-eq? @_type_or_value "function_type" "fun_expression" "function_expression"))

(function_declaration_left
  .
  (_) @function)

(function_declaration_left
  .
  (access_modifier)
  .
  (_) @function)

(extern_binding
  (identifier) @function)

(exception_definition
  .
  "exception"
  .
  (long_identifier) @type.definition)

(argument_patterns
  [
    (const)
    (long_identifier)
    (_pattern)
  ] @variable.parameter)

(argument_patterns
  (typed_pattern
    (_pattern) @variable.parameter
    (_type) @type))

(argument_patterns
  (array_pattern
    (_pattern)? @variable.parameter))

(argument_patterns
  (list_pattern
    (_pattern)? @variable.parameter))

((argument_patterns
  (long_identifier
    (identifier) @character.special))
  (#eq? @character.special "_"))

(member_defn
  (method_or_prop_defn
    (property_or_ident
      instance: (identifier) @variable.parameter.builtin
      method: (identifier) @function.method)))

(member_defn
  (method_or_prop_defn
    args: (_) @variable.parameter))

(member_defn
  (method_or_prop_defn
    (property_or_ident
      !instance) @function.method))

(application_expression
  .
  (_) @function.call
  .
  (_) @variable)

; `new Foo(1)`, `new Foo<int>()`, `{ new IFoo with ... }`
(prefixed_expression
  "new"
  .
  (application_expression
    .
    [
      (long_identifier_or_op) @type
      (typed_expression
        .
        (long_identifier_or_op) @type)
    ]))

(object_expression
  "new"
  .
  (_) @type)

(dot_expression
  base: [
    (long_identifier_or_op)
    (index_expression)
    (paren_expression)
  ] @variable)

(dot_expression
  field: (_) @variable.member)

(application_expression
  .
  (dot_expression
    field: (_) @function.method.call))

((infix_expression
  .
  (_)
  .
  (infix_op) @operator
  .
  (_) @function.call)
  (#eq? @operator "|>"))

((infix_expression
  .
  (_) @function.call
  .
  (infix_op) @operator
  .
  (_))
  (#eq? @operator "<|"))

[
  (xint)
  (int)
  (int16)
  (uint16)
  (int32)
  (uint32)
  (int64)
  (uint64)
  (nativeint)
  (unativeint)
] @number

[
  (ieee32)
  (ieee64)
  (float)
  (decimal)
] @number.float

(bool) @boolean

[
  (string)
  (triple_quoted_string)
  (verbatim_string)
] @spell @string

(fsi_directive_decl
  (string) @string.special.path)

(char) @character

(compiler_directive_decl) @keyword.directive

(preproc_line
  "#line" @keyword.directive)

(attribute
  target: (identifier)? @keyword
  (_type) @attribute)

[
  "("
  ")"
  "{"
  "}"
  ".["
  "["
  "]"
  "[|"
  "|]"
  "{|"
  "|}"
] @punctuation.bracket

[
  "[<"
  ">]"
] @punctuation.special

(format_string_eval
  [
    "{"
    "}"
  ] @punctuation.special)

[
  ","
  ";"
  ":"
  "."
  "->"
] @punctuation.delimiter

[
  "|"
  "="
  ">"
  "<"
  "-"
  "~"
  "<-"
  "&"
  "&&"
  "||"
  ":>"
  ":?>"
  ":?"
  "::"
  ".."
  "*"
  (infix_op)
  (prefix_op)
  (op_identifier)
] @operator

(generic_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

; The "<" is not in the tree
(typed_expression
  ">" @punctuation.bracket)

[
  "if"
  "then"
  "else"
  "elif"
  "when"
  "match"
  "match!"
] @keyword.conditional

(type_argument_constraints
  "when" @keyword)

[
  "or"
  "not"
  "upcast"
  "downcast"
] @keyword.operator

[
  "return"
  "return!"
  "yield"
  "yield!"
] @keyword.return

[
  "for"
  "while"
  "downto"
  "to"
  "done"
  "while!"
] @keyword.repeat

[
  "open"
  "#r"
  "#load"
] @keyword.import

[
  "abstract"
  "static"
  "inline"
  "mutable"
  "override"
  "rec"
  "global"
  (access_modifier)
  "default"
] @keyword.modifier

[
  "fun"
  "function"
  "extern"
] @keyword.function

[
  "delegate"
  "enum"
  "type"
  "interface"
  "class"
  "struct"
  "namespace"
  "module"
] @keyword.type

((identifier) @function.builtin
  (#any-of? @function.builtin "failwith" "failwithf" "raise" "reraise"))

[
  "let"
  "let!"
  "use"
  "use!"
  "and"
  "inherit"
  "as"
  "begin"
  "end"
  "in"
  "do"
  "do!"
  "get"
  "set"
  "lazy"
  "new"
  "of"
  "val"
  "with"
  "and!"
  "member"
] @keyword

"assert" @keyword.debug

(for_expression
  [
    "in"
    "do"
  ] @keyword.repeat)

(short_comp_expression
  "in" @keyword.repeat)

(while_expression
  "do" @keyword.repeat)

[
  (prefixed_expression
    "new" @keyword.operator)
  (object_expression
    "new" @keyword.operator)
]

(additional_constr_defn
  "new" @keyword.function)

[
  "null"
  (unit)
] @constant.builtin

(match_expression
  "with" @keyword.conditional)

(try_expression
  [
    "try"
    "with"
    "finally"
  ] @keyword.exception)

"exception" @keyword.exception

((_type
  (simple_type
    (long_identifier
      (identifier) @type.builtin)))
  (#any-of? @type.builtin
    "bool" "byte" "sbyte" "int16" "uint16" "int" "uint" "int64" "uint64" "nativeint" "unativeint"
    "decimal" "float" "double" "float32" "single" "char" "string" "unit"))

(preproc_if
  [
    "#if" @keyword.directive
    "#endif" @keyword.directive
  ]
  condition: (_)? @keyword.directive)

(preproc_else
  "#else" @keyword.directive)

((identifier) @module.builtin
  (#any-of? @module.builtin
    "Array" "Async" "Directory" "File" "List" "Option" "Path" "Map" "Set" "Lazy" "Seq" "Task"
    "String" "Result"))

((declaration_expression
  (attributes
    (attribute
      (simple_type
        (long_identifier
          (identifier) @_attribute))))
  .
  (function_or_value_defn
    (value_declaration_left
      (identifier_pattern) @constant)))
  (#eq? @_attribute "Literal"))
