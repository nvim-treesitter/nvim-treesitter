; Keywords
"select" @keyword.conditional

[
  "asc"
  "desc"
] @keyword.modifier

[
  "in"
  "match"
] @keyword.operator

; Operators
[
  "=="
  "!="
  ">"
  ">="
  "<"
  "<="
  "&&"
  "||"
  "!"
  "+"
  "-"
  "*"
  "/"
  "%"
  "**"
  ".."
  "|"
] @operator

; Punctuation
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
  ":"
  "."
  "->"
  "=>"
] @punctuation.delimiter

"..." @punctuation.special

; Exclusive range
(binary_expression
  "..." @operator)

; Literals
(string) @string

(number) @number

[
  (true)
  (false)
] @boolean

; Special references
(null) @constant.builtin

(star
  "*" @character.special)

[
  (parent)
  (this)
] @variable.builtin

; Identifiers
(identifier) @variable

(attribute_access
  [
    "."
    "->"
  ]
  .
  (identifier) @variable.member)

; Parameters
(parameter
  "$" @variable.parameter
  (identifier) @variable.parameter)

; Function calls
(function_call
  (identifier) @function.call)

(order_function
  "order" @function.builtin)

; Comments
(comment) @comment @spell

; String keys in projections/objects
(pair
  .
  (literal
    (string) @property))

; Highlight field names in projections
(projection
  (identifier) @property)

; Built-in functions (essential GROQ functions)
(function_call
  (identifier) @function.builtin
  (#any-of? @function.builtin
    "count" "length" "defined" "references" "now" "dateTime" "coalesce" "unique" "max" "min" "sum"
    "avg" "round" "floor" "ceil" "abs" "sqrt" "upper" "lower" "string" "number" "boolean" "array"
    "object" "type" "global" "sanity" "path" "delta" "after" "before"))
