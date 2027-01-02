; Punctuation
[
  ","
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "<<"
  ">>"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

"%" @punctuation.special

; Identifiers
(identifier) @variable

; Wildcard
((identifier) @character.special
  (#eq? @character.special "_"))

; `...` in type specifications
(identifier
  "..." @punctuation.special)

; Comments
(comment) @comment @spell

; Strings
[
  (string)
  (charlist)
] @string

; Modules
(alias) @module

; Atoms & Keywords
[
  (atom)
  (quoted_atom)
  (keyword)
  (quoted_keyword)
] @string.special.symbol

; Interpolation
(interpolation
  [
    "#{"
    "}"
  ] @punctuation.special)

; Escape sequences
(escape_sequence) @string.escape

; Integers
(integer) @number

; Floats
(float) @number.float

; Characters
(char) @character

; Booleans
(boolean) @boolean

; Nil
(nil) @constant.builtin

; Operators
(operator_identifier) @operator

(unary_operator
  operator: _ @operator)

(binary_operator
  operator: _ @operator)

(binary_operator
  operator: [
    "=>"
    "::"
  ] @punctuation.delimiter)

; Pipe Operator
(binary_operator
  operator: "|>"
  right: (identifier) @function.call)

(dot
  operator: _ @punctuation.delimiter)

(stab_clause
  operator: _ @punctuation.delimiter)

; Local Function Calls
(call
  target: (identifier) @function.call)

; Remote Function Calls
(call
  target: (dot
    left: [
      (atom) @module
      (_)
    ]
    right: (identifier) @function.call)
  (arguments))

; Definition Function Calls
(call
  target: ((identifier) @keyword.function
    (#any-of? @keyword.function
      "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))
  (arguments
    [
      (call
        (identifier) @function)
      (identifier) @function
      (binary_operator
        left: (call
          target: (identifier) @function)
        operator: "when")
    ])?)

(call
  target: ((identifier) @keyword.type
    (#any-of? @keyword.type "defexception" "defmodule" "defprotocol" "defstruct")))

; Kernel Keywords & Special Forms
(call
  target: ((identifier) @keyword
    (#any-of? @keyword
      "defimpl" "defoverridable" "else" "quote" "super" "unquote" "unquote_splicing" "with")))

(call
  target: ((identifier) @keyword.import
    (#any-of? @keyword.import "alias" "import" "require" "use")))

(call
  target: ((identifier) @keyword.conditional
    (#any-of? @keyword.conditional "case" "cond" "if" "receive" "unless")))

(call
  target: ((identifier) @keyword.repeat
    (#eq? @keyword.repeat "for")))

(call
  target: ((identifier) @keyword.exception
    (#any-of? @keyword.exception "catch" "raise" "reraise" "throw" "try")))

; Special Constants
((identifier) @constant.builtin
  (#eq? @constant.builtin "__DIR__"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "__CALLER__" "__ENV__" "__MODULE__" "__STACKTRACE__"))

; Reserved Keywords
[
  "after"
  "do"
  "end"
] @keyword

[
  "when"
  "else"
] @keyword.conditional

; Constraints of type variables in `@spec`
(binary_operator
  operator: "when" @keyword
  right: (keywords))

[
  "catch"
  "rescue"
] @keyword.exception

(anonymous_function
  [
    "fn"
    "end"
  ] @keyword.function)

; Operator Keywords
[
  "and"
  "in"
  "not in"
  "not"
  "or"
] @keyword.operator

; Capture Operator
(unary_operator
  operator: "&"
  operand: (binary_operator
    left: [
      (call
        target: (dot
          left: (_)
          right: (identifier) @function))
      (identifier) @function
    ]
    operator: "/"
    right: (integer)))

; Capture Argument (e.g. `&1`)
(unary_operator
  operator: "&" @variable.parameter.builtin
  operand: (integer) @variable.parameter.builtin)

; Non-String Sigils
(sigil
  "~" @string.special
  (sigil_name) @string.special @_sigil_name
  quoted_start: _ @string.special
  quoted_end: _ @string.special
  ((sigil_modifiers) @string.special)?
  (#not-any-of? @_sigil_name "s" "S" "r" "R"))

((sigil
  (sigil_name) @_sigil_name
  quoted_start: _ @string.regexp
  quoted_end: _ @string.regexp) @string.regexp
  (#any-of? @_sigil_name "r" "R"))

; String Sigils
(sigil
  "~" @string
  (sigil_name) @string @_sigil_name
  quoted_start: _ @string
  (quoted_content) @string
  quoted_end: _ @string
  ((sigil_modifiers) @string)?
  (#any-of? @_sigil_name "s" "S"))

; Module attributes
(unary_operator
  operator: "@"
  operand: [
    (identifier)
    (call
      target: (identifier))
  ] @constant) @constant

; Documentation
(unary_operator
  operator: "@"
  operand: (call
    target: ((identifier) @_identifier
      (#any-of? @_identifier "moduledoc" "typedoc" "shortdoc" "doc")) @comment.documentation
    (arguments
      [
        (string) @string.documentation
        (boolean)
        (charlist) @string.documentation
        (sigil
          "~" @string.documentation
          (sigil_name) @string.documentation
          quoted_start: _ @string.documentation
          (quoted_content) @string.documentation
          quoted_end: _ @string.documentation) @string.documentation
      ]))) @comment.documentation
