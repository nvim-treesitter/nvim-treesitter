(variable) @variable

(identifier) @variable

((variable) @variable.builtin
  (#eq? @variable.builtin "$this"))

(scoped_identifier
  (qualified_identifier
    (identifier) @type))

(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))

"function" @keyword.function

[
  "implements"
  "using"
  "attribute"
  "const"
  "extends"
  "insteadof"
  "print"
  "echo"
  "where"
  "as"
  "super"
  "unset"
] @keyword

[
  "class"
  "type"
  "interface"
  "namespace"
  "newtype"
  "trait"
  "enum"
] @keyword.type

[
  "async"
  "await"
  "concurrent"
] @keyword.coroutine

[
  "use"
  "include"
  "include_once"
  "require"
  "require_once"
] @keyword.import

(use_type
  [
    "namespace"
    "function"
    "type"
    "const"
  ] @keyword.import)

(anonymous_function_expression
  (use_clause
    "use" @keyword))

(require_extends_clause
  "require" @keyword)

(require_implements_clause
  "require" @keyword)

[
  "new"
  "clone"
  "?as"
  "is"
] @keyword.operator

(as_expression
  "as" @keyword.operator)

(foreach_statement
  "as" @keyword.repeat)

(type_const_declaration
  "const" @keyword.modifier)

(use_clause
  "as" @keyword.import)

[
  "return"
  "yield"
] @keyword.return

[
  (abstract_modifier)
  (final_modifier)
  (static_modifier)
  (visibility_modifier)
  (xhp_modifier)
  (inout_modifier)
] @keyword.modifier

[
  "shape"
  "tuple"
  (array_type)
  "bool"
  "float"
  "int"
  "string"
  "arraykey"
  "void"
  "nonnull"
  "mixed"
  "dynamic"
  "noreturn"
] @type.builtin

(null) @constant.builtin

[
  (true)
  (false)
] @boolean

(type_specifier) @type

(type_specifier
  (qualified_identifier
    (identifier) @type .))

(new_expression
  (scope_identifier) @type)

(new_expression
  (qualified_identifier
    (identifier) @type .))

(alias_declaration
  "newtype"
  .
  (_) @type)

(alias_declaration
  "type"
  .
  (_) @type)

(class_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(trait_declaration
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(enum_class_declaration
  name: (identifier) @type)

(abstract_enum_class_declaration
  name: (identifier) @type)

(type_parameter
  name: (identifier) @type)

(collection
  (qualified_identifier
    (identifier) @type .))

[
  "@required"
  "@lateinit"
] @attribute

(module_attribute
  (qualified_identifier
    (identifier) @attribute .))

(attribute_modifier
  (qualified_identifier
    (identifier) @attribute .))

[
  "="
  "??="
  ".="
  "|="
  "^="
  "&="
  "<<="
  ">>="
  "+="
  "-="
  "*="
  "/="
  "%="
  "**="
  "|>"
  "??"
  "||"
  "&&"
  "|"
  "^"
  "&"
  "=="
  "!="
  "==="
  "!=="
  "<"
  ">"
  "<="
  ">="
  "<=>"
  "<<"
  ">>"
  "+"
  "-"
  "."
  "*"
  "/"
  "%"
  "**"
  "++"
  "--"
  "!"
  "?:"
  "@"
  "?"
  "~"
  (like_modifier)
  (nullable_modifier)
  (soft_modifier)
] @operator

[
  "..."
  (open_modifier)
  (optional_modifier)
] @punctuation.special

(integer) @number

(float) @number.float

(parameter
  (variable) @variable.parameter)

(property_declarator
  name: (variable) @variable.member)

(selection_expression
  selection_operator: _
  .
  [
    (identifier) @variable.member
    (qualified_identifier
      (identifier) @variable.member .)
  ])

(const_declarator
  name: (identifier) @constant)

(enumerator
  .
  (identifier) @constant)

(scoped_identifier
  "::"
  .
  (identifier) @constant)

(call_expression
  function: (qualified_identifier
    (identifier) @function.call .))

(call_expression
  function: (scoped_identifier
    (identifier) @function.method.call .))

(call_expression
  function: (selection_expression
    (qualified_identifier
      (identifier) @function.method.call .)))

(qualified_identifier
  (_) @module
  .
  (_))

(use_statement
  (qualified_identifier
    (_) @module .)
  (use_clause))

(use_statement
  (use_type
    "namespace")
  (use_clause
    (qualified_identifier
      (identifier) @module .)
    alias: (identifier)? @module))

(use_statement
  (use_type
    "const")
  (use_clause
    (qualified_identifier
      (identifier) @constant .)
    alias: (identifier)? @constant))

(use_statement
  (use_type
    "function")
  (use_clause
    (qualified_identifier
      (identifier) @function .)
    alias: (identifier)? @function))

(use_statement
  (use_type
    "type")
  (use_clause
    (qualified_identifier
      (identifier) @type .)
    alias: (identifier)? @type))

(use_clause
  (use_type
    "namespace")
  (qualified_identifier
    (_) @module .)
  alias: (identifier)? @module)

(use_clause
  (use_type
    "function")
  (qualified_identifier
    (_) @function .)
  alias: (identifier)? @function)

(use_clause
  (use_type
    "const")
  (qualified_identifier
    (_) @constant .)
  alias: (identifier)? @constant)

(use_clause
  (use_type
    "type")
  (qualified_identifier
    (_) @type .)
  alias: (identifier)? @type)

(function_declaration
  name: (identifier) @function)

(method_declaration
  name: (identifier) @function.method)

((method_declaration
  name: (identifier) @constructor)
  (#eq? @constructor "__construct"))

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "<<"
  ">>"
] @punctuation.bracket

(binary_expression
  [
    "<<"
    ">>"
  ] @operator)

(xhp_open
  [
    "<"
    ">"
  ] @tag.delimiter)

(xhp_open_close
  [
    "<"
    "/>"
  ] @tag.delimiter)

(xhp_close
  [
    "</"
    ">"
  ] @tag.delimiter)

[
  ";"
  "::"
  ":"
  ","
  "->"
  "=>"
  "==>"
] @punctuation.delimiter

(qualified_identifier
  "\\" @punctuation.delimiter)

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

[
  "if"
  "else"
  "elseif"
  "switch"
  "case"
  "default"
] @keyword.conditional

[
  "try"
  "catch"
  "finally"
  "throw"
] @keyword.exception

[
  "for"
  "while"
  "foreach"
  "do"
  "continue"
  "break"
] @keyword.repeat

[
  (string)
  (heredoc)
  (xhp_string)
] @string

[
  (xhp_open)
  (xhp_open_close)
  (xhp_close)
] @tag

(xhp_attribute
  (xhp_identifier) @tag.attribute)

(list_expression
  "list" @function.builtin)

(scope_identifier) @variable.builtin
