; Includes
[
  "package"
  "import"
] @keyword.import

; Namespaces
(package_identifier) @module

(import_spec
  [
    "."
    "_"
  ] @punctuation.special)

[
  (attr_path)
  (package_path)
] @string.special.url ; In attributes

; Attributes
(attribute) @attribute

; Conditionals
[
  "if"
  "else"
  "otherwise"
  "fallback"
] @keyword.conditional

; Repeats
[
  "for"
  "in"
] @keyword.repeat

(for_clause
  "_" @character.special)

; Keywords
"let" @keyword

"try" @keyword.exception

"func" @keyword.function

; Operators
[
  "+"
  "-"
  "*"
  "/"
  "|"
  "&"
  "||"
  "&&"
  "=="
  "!="
  "<"
  "<="
  ">"
  ">="
  "=~"
  "!~"
  "!"
  "="
  "~"
] @operator

; Variables
(identifier) @variable

(attribute
  name: (identifier) @attribute)

; Fields & Properties
(field
  (label
    (identifier) @property))

(selector_expression
  (_)
  (identifier) @variable.member)

; Functions
(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (selector_expression
    (_)
    (identifier) @function.call))

(call_expression
  function: (builtin_function) @function.call)

(builtin_function) @function.builtin

; Parameters
(parameter
  name: (identifier) @variable.parameter)

(labeled_argument
  label: (identifier) @variable.parameter)

; Types
(primitive_type) @type.builtin

((identifier) @type
  (#lua-match? @type "^_?#"))

[
  (slice_type)
  (pointer_type)
] @type ; In attributes

; Punctuation
[
  ","
  ":"
  "->"
] @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

[
  "("
  ")"
] @punctuation.bracket

[
  (ellipsis)
  "?"
] @punctuation.special

(required
  "!" @punctuation.special)

; marks the default value
(unary_expression
  "*" @punctuation.special)

(spread_expression
  "..." @punctuation.special)

; Literals
(string) @string

[
  (escape_char)
  (escape_unicode)
] @string.escape

(number) @number

(float) @number.float

(si_unit
  (float)
  (_) @string.special.symbol)

(boolean) @boolean

[
  (null)
  (top)
  (bottom)
] @constant.builtin

; Interpolations
(interpolation
  "\\(" @punctuation.special
  (_)
  ")" @punctuation.special)

(interpolation
  "\\("
  (identifier) @variable
  ")")

; Comments
(comment) @comment @spell
