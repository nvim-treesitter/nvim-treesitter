(identifier) @variable

(preprocessor_macro_definition
  name: (identifier) @function.macro)

(preprocessor_macro_expansion) @function.macro

(preprocessor_constant) @constant.macro

(number) @number

(string) @string

(escape_sequence) @string.escape

[
  (script_argument_string)
  (script_argument_number)
] @constant

(probe_point_component) @function

(function_definition
  name: (identifier) @function)

(parameter
  name: (identifier) @variable.parameter)

(type) @type.builtin

(aggregation_operator) @attribute

(member_expression
  member: (identifier) @variable.member)

(call_expression
  function: (identifier) @function.call)

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "print" "printd" "printdln" "printf" "println" "sprint" "sprintd" "sprintdln" "sprintf"
    "sprintln"))

; `$$vars`; `$foo` is a variable of the probed program
((identifier) @variable.builtin
  (#lua-match? @variable.builtin "^%$%$"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "$return" "$return$" "$return$$"))

(shebang_line) @keyword.directive

(comment) @comment @spell

[
  "!"
  "!="
  "!~"
  "$"
  "$$"
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "."
  ".="
  "/"
  "/="
  "<"
  "<<"
  "<<<"
  "<<="
  "<="
  "="
  "=="
  "=~"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

[
  ","
  ":"
  (null_statement)
  "->"
] @punctuation.delimiter

(probe_point
  "." @punctuation.delimiter)

(sufficiency_mark
  [
    "!"
    "?"
  ] @punctuation.special)

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

[
  "%{"
  "%}"
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

"probe" @keyword

"function" @keyword.function

[
  "in"
  "delete"
] @keyword.operator

[
  "return"
  "next"
] @keyword.return

[
  "if"
  "else"
] @keyword.conditional

[
  "break"
  "continue"
  "for"
  "foreach"
  "limit"
  "while"
] @keyword.repeat

(foreach_statement
  "in" @keyword.repeat)

[
  "try"
  "catch"
] @keyword.exception

[
  "%("
  "%)"
  "%:"
  "%?"
  (preprocessor_tokens)
  (embedded_code)
] @keyword.directive

"@define" @keyword.directive.define

"private" @keyword.modifier

"global" @keyword
