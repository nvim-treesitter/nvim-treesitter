; highlights.scm
; highlight comments
(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))

(member_access_expression
  (_)
  (identifier) @variable.member)

; highlight constants
((member_access_expression
  (identifier) @constant)
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

; highlight types and probable types
(type
  (symbol
    (_)? @module
    (identifier) @type))

((member_access_expression
  .
  (identifier) @type)
  (#lua-match? @type "^%u[%w_][%w_]+$"))

; highlight the qualifier of a constant (`Namespace.Type.CONSTANT`)
((member_access_expression
  (member_access_expression
    (member_access_expression) @module
    (identifier) @type)
  (identifier) @constant)
  (#lua-match? @type "^%u")
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

; highlight creation methods in object creation expressions
((object_creation_expression
  (type
    (symbol
      (symbol
        (symbol)? @module
        (identifier) @type)
      (identifier) @constructor)))
  (#lua-match? @constructor "^[%l][%l%d_]*$"))

(unqualified_type
  (symbol
    .
    (identifier) @type))

(unqualified_type
  (symbol
    (symbol) @module
    (identifier) @type))

(attribute) @attribute

(attribute_argument
  .
  (identifier) @property)

(namespace_declaration
  (symbol) @module)

(delegate_declaration
  (symbol) @type.definition)

(signal_declaration
  (symbol) @variable.member)

(method_declaration
  (symbol
    (symbol) @type
    (identifier) @function.method))

(method_declaration
  (symbol
    (identifier) @function.method))

(namespace_member
  (method_declaration
    (symbol
      (identifier) @function)))

(local_declaration
  (assignment
    (identifier) @variable))

(local_function_declaration
  (identifier) @function)

(destructor_declaration
  (identifier) @function.method)

(creation_method_declaration
  (symbol
    (symbol) @type
    (identifier) @constructor))

(creation_method_declaration
  (symbol
    (identifier) @constructor))

(enum_declaration
  (symbol) @type)

(enum_value
  (identifier) @constant)

(errordomain_declaration
  (symbol) @type)

(errorcode
  (identifier) @constant)

(constant_declaration
  (identifier) @constant)

(method_call_expression
  (member_access_expression
    (identifier) @function.call))

(method_call_expression
  (member_access_expression
    (_)
    (identifier) @function.method.call))

; highlight functions from GLib
((method_call_expression
  (member_access_expression
    (identifier) @function.builtin))
  (#lua-match? @function.builtin "^assert[%w_]*$"))

((method_call_expression
  (member_access_expression
    (identifier) @function.builtin))
  (#any-of? @function.builtin "error" "info" "debug" "print" "warning" "warning_once"))

(lambda_expression
  (identifier) @variable.parameter)

(parameter
  (identifier) @variable.parameter)

(property_declaration
  (symbol
    (symbol) @type
    (identifier) @variable.member))

(property_declaration
  (symbol
    (identifier) @variable.member))

(field_declaration
  (identifier) @variable.member)

(member_initializer
  .
  (identifier) @variable.member)

[
  (this_access)
  (base_access)
] @variable.builtin

(value_access) @variable.parameter.builtin

(boolean) @boolean

(character) @character

(escape_sequence) @string.escape

(integer) @number

(null) @constant.builtin

(real) @number.float

(regex) @string.regexp

(string) @string

(string_formatter) @string.special

(template_string) @string

; for identifiers in template strings without a capture of their own
(template_string_expression) @variable

(verbatim_string) @string

"void" @type.builtin

(if_directive
  expression: (identifier) @constant.macro)

(elif_directive
  expression: (identifier) @constant.macro)

[
  "const"
  "construct"
  "default"
  "get"
  "lock"
  "new"
  "set"
  "signal"
  "var"
  "with"
  "requires"
  "ensures"
] @keyword

(constructor_declaration
  "construct" @keyword.function)

(switch_section
  "default" @keyword.conditional)

[
  "enum"
  "errordomain"
  "class"
  "struct"
  "interface"
  "namespace"
  "delegate"
] @keyword.type

[
  "async"
  "yield"
] @keyword.coroutine

[
  "dynamic"
  "out"
  "owned"
  "partial"
  "ref"
  "weak"
  "unowned"
  "abstract"
  "inline"
  "override"
  "virtual"
  "params"
] @keyword.modifier

[
  "case"
  "else"
  "if"
  "switch"
] @keyword.conditional

(if_directive
  "if" @keyword.directive)

(elif_directive
  "elif" @keyword.directive)

(else_directive
  "else" @keyword.directive)

(endif_directive) @keyword.directive

[
  "extern"
  "internal"
  "private"
  "protected"
  "public"
  "static"
] @keyword.modifier

[
  "and"
  "as"
  "delete"
  "in"
  "is"
  "not"
  "or"
  "sizeof"
  "typeof"
] @keyword.operator

"using" @keyword.import

(using_directive
  (symbol) @module)

(symbol
  "global::" @module.builtin)

(array_creation_expression
  "new" @keyword.operator)

(object_creation_expression
  "new" @keyword.operator)

(member_declaration_modifier
  "new" @keyword.modifier)

(signal_declaration_modifier
  "new" @keyword.modifier)

[
  "break"
  "continue"
  "do"
  "for"
  "foreach"
  "while"
] @keyword.repeat

(foreach_statement
  "in" @keyword.repeat)

[
  "catch"
  "finally"
  "throw"
  "throws"
  "try"
] @keyword.exception

"return" @keyword.return

[
  "="
  "=="
  "+"
  "+="
  "-"
  "-="
  "++"
  "--"
  "|"
  "|="
  "&"
  "&="
  "^"
  "^="
  "/"
  "/="
  "*"
  "*="
  "%"
  "%="
  "<<"
  "<<="
  ">>"
  ">>="
  "!"
  "!="
  "~"
  "??"
  "?"
  "<"
  "<="
  ">"
  ">="
  "||"
  "&&"
] @operator

[
  ","
  ";"
  ":"
  "->"
  "=>"
  "."
  "?."
] @punctuation.delimiter

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

"..." @punctuation.special

(destructor_declaration
  "~" @punctuation.special)

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(template_string_expression
  [
    "$"
    "$("
    ")"
  ] @punctuation.special)
