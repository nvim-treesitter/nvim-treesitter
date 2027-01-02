; Brackets and operators
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  "."
  ":"
  "->"
] @punctuation.delimiter

[
  "!="
  "%"
  "%="
  "&"
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "+="
  "-"
  "-="
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "^"
  "^="
  "|"
  "|="
] @operator

; Keywords
[
  "for"
  "let"
  "recover"
] @keyword

[
  "async"
  "await"
] @keyword.coroutine

"fn" @keyword.function

"import" @keyword.import

[
  "and"
  "or"
  "as"
] @keyword.operator

(import_as
  "as" @keyword.import)

[
  "impl"
  "trait"
  "type"
] @keyword.type

[
  "extern"
  (modifier)
  (visibility)
  "inline"
  "noinline"
  "copy"
  "move"
  "mut"
  "ref"
  "uni"
] @keyword.modifier

(extern_import
  "extern" @keyword.import)

; Borrow expressions
(ref
  "ref" @keyword.operator)

(mut
  "mut" @keyword.operator)

[
  "in"
  "loop"
  "while"
  (break)
  (next)
] @keyword.repeat

(for
  "for" @keyword.repeat)

"return" @keyword.return

[
  "throw"
  "try"
] @keyword.exception

[
  "case"
  "else"
  "if"
  "match"
] @keyword.conditional

(define_case
  "case" @keyword)

; Identifiers/variable references
(identifier) @variable

; Comments
(line_comment) @comment @spell

; Literals
(self) @variable.builtin

(nil) @constant.builtin

[
  (true)
  (false)
] @boolean

(integer) @number

(float) @number.float

(string) @string

(escape_sequence) @string.escape

(rest_argument) @punctuation.special

(interpolation
  "${" @punctuation.special
  "}" @punctuation.special)

(constant) @constant

; Patterns
(integer_pattern) @number

(string_pattern) @string

(constant_pattern) @constant

(boolean_pattern) @boolean

; Types
(generic_type
  name: _ @type)

(type) @type

(type_parameter
  name: (constant) @type)

; Imports
(extern_import
  path: _ @string)

(import
  (path
    (identifier) @module))

; Classes
(class
  name: _ @type)

(define_field
  name: _ @variable.member)

; Traits
(trait
  name: _ @type)

; Implementations
(implement_trait
  class: _ @type)

(reopen_class
  name: _ @type)

(bound
  name: _ @type)

; Methods
(method
  name: _ @function)

(external_function
  name: _ @function)

(class_body
  (method
    name: _ @function.method))

(trait_body
  (method
    name: _ @function.method))

(implement_trait_body
  (method
    name: _ @function.method))

(reopen_class_body
  (method
    name: _ @function.method))

(argument
  name: _ @variable.parameter)

(named_argument
  name: _ @variable.parameter)

(call
  name: (name) @function.call)

(call
  receiver: (_)
  name: (name) @function.method.call)

((call
  name: (name) @constructor)
  (#lua-match? @constructor "^%u"))

(field) @variable.member

(not
  "!" @operator)
