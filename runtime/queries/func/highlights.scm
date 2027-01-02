; Include
"#include" @keyword.import

(include_path) @string.special.path

; Preproc
"#pragma" @keyword.directive

(pragma_directive
  [
    "version"
    "not-version"
    "test-version-set"
  ] @keyword.directive)

; Keywords
[
  "asm"
  "const"
  "forall"
  "global"
  (var)
] @keyword

"type" @keyword.type

"return" @keyword.return

; Conditionals
[
  "if"
  "ifnot"
  "else"
  "elseif"
  "elseifnot"
] @keyword.conditional

; Exceptions
[
  "try"
  "catch"
] @keyword.exception

; Repeats
[
  "do"
  "repeat"
  "until"
  "while"
] @keyword.repeat

; Qualifiers
[
  "impure"
  "inline"
  "inline_ref"
  "method_id"
] @keyword.modifier

; Variables
(identifier) @variable

; Constants
(const_var_declarations
  name: (identifier) @constant)

; Functions/Methods
(function_definition
  name: (function_name) @function)

(function_application
  function: (identifier) @function.call)

(method_call
  method_name: (identifier) @function.method.call)

; Parameters
(parameter) @variable.parameter

; Types
(type_identifier) @type

(primitive_type) @type.builtin

; Operators
[
  "="
  "+="
  "-="
  "*="
  "/="
  "~/="
  "^/="
  "%="
  "~%="
  "^%="
  "<<="
  ">>="
  "~>>="
  "^>>="
  "&="
  "|="
  "^="
  "=="
  "<"
  ">"
  "<="
  ">="
  "!="
  "<=>"
  "<<"
  ">>"
  "~>>"
  "^>>"
  "-"
  "+"
  "|"
  "^"
  "*"
  "/"
  "%"
  "~/"
  "^/"
  "~%"
  "^%"
  "/%"
  "&"
  "~"
] @operator

; Literals
[
  (string)
  (asm_instruction)
] @string

[
  (string_type)
  (underscore)
] @character.special

(number) @number

; Punctuation
(method_call
  [
    "."
    "~"
  ] @punctuation.delimiter)

[
  "{"
  "}"
] @punctuation.bracket

[
  "("
  ")"
  "()"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

[
  ";"
  ","
  "->"
] @punctuation.delimiter

; Comments
(comment) @comment @spell
