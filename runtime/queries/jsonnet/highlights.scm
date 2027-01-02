(id) @variable

(comment) @comment @spell

; Literals
(null) @constant.builtin

(string) @string

(number) @number

[
  (true)
  (false)
] @boolean

; Keywords
"for" @keyword.repeat

"in" @keyword.operator

(forspec
  "in" @keyword.repeat)

"function" @keyword.function

[
  "if"
  "then"
  "else"
] @keyword.conditional

(local) @keyword

(tailstrict) @keyword.modifier

"error" @keyword.exception

"assert" @keyword.debug

[
  (dollar)
  (self)
  (super)
] @variable.builtin

((id) @variable.builtin
  (#eq? @variable.builtin "std"))

; Operators
[
  (multiplicative)
  (additive)
  (bitshift)
  (comparison)
  (equality)
  (bitand)
  (bitxor)
  (bitor)
  (and)
  (or)
  (unaryop)
] @operator

; Punctuation
[
  "["
  "]"
  "{"
  "}"
  "("
  ")"
] @punctuation.bracket

[
  "."
  ","
  ";"
  ":"
] @punctuation.delimiter

[
  "::"
  ":::"
] @punctuation.special

(field
  (fieldname)
  "+" @punctuation.special)

; Imports
[
  (import)
  (importstr)
] @keyword.import

; Fields
(fieldname
  (id) @property)

(fieldname
  (string
    (string_content) @property))

; Functions
(field
  function: (fieldname
    (id) @function.method))

(field
  function: (fieldname
    (string
      (string_content) @function.method)))

(field
  (fieldname
    (id) @function.method)
  .
  [
    ":"
    "::"
    ":::"
  ]
  .
  (anonymous_function))

(param
  identifier: (id) @variable.parameter)

(bind
  (id) @variable)

(bind
  function: (id) @function)

(bind
  (id) @function
  .
  "="
  .
  (anonymous_function))

; Function call
(functioncall
  (fieldaccess
    last: (id) @function.method.call)?
  (fieldaccess_super
    (id) @function.method.call)?
  (id)? @function.call
  "("
  (args
    (named_argument
      (id) @variable.parameter))?
  ")")
