; highlights.scm
; See this for full list: https://github.com/nvim-treesitter/nvim-treesitter/blob/master/CONTRIBUTING.md
; Comments
(line_comment) @comment @spell

(block_comment) @comment @spell

; Argument definition
(argument
  name: (identifier) @variable.parameter)

"..." @punctuation.special ; variable argument

; For function calls
(named_argument
  name: (identifier) @variable.parameter)

; Variables
(local_var
  name: (identifier) @variable)

(environment_var
  name: (identifier) @variable.builtin)

(builtin_var) @variable.builtin

(builtin_var
  [
    "inf"
    "nil"
  ] @constant.builtin)

; Functions
(function_definition
  name: (variable
    (_
      (identifier) @function)))

; Methods
(function_call
  name: (_) @function.method.call)

; Collections
(associative_item
  (identifier) @property)

; Classes
(class) @type

(parent_class) @type

(instance_method_name) @function.method

(class_method_name) @function.method

; Literals
(bool) @boolean

(number) @number

(float) @number.float

(string) @string

(escape_sequence) @string.escape

(symbol) @string.special.symbol

; Conditionals
((function_call
  name: (_) @keyword.conditional)
  (#any-of? @keyword.conditional "if" "case" "switch"))

((function_call
  name: (_) @keyword.repeat)
  (#any-of? @keyword.repeat "for" "forBy" "while"))

((function_call
  name: (_) @keyword.exception)
  (#any-of? @keyword.exception "try" "protect"))

; Operators
[
  "&&"
  "||"
  "&"
  "|"
  "^"
  "=="
  "!="
  "==="
  "!=="
  "<"
  "<="
  ">"
  ">="
  "<<"
  ">>"
  "+"
  "-"
  "*"
  "/"
  "%"
  "="
  "@"
  "|@|"
  "@@"
  "@|@"
  "++"
  "+/+"
  ".."
  ; Nil checks
  "?"
  "!?"
  "??"
  ; Duplication
  "!"
] @operator

; class method
(class_def_body
  "*" @punctuation.special)

; getter and setter
(instance_var
  [
    "<"
    ">"
    "<>"
  ] @punctuation.special)

(classvar
  [
    "<"
    ">"
    "<>"
  ] @punctuation.special)

(const
  [
    "<"
    ">"
    "<>"
  ] @punctuation.special)

; Keywords
[
  "arg"
  "classvar"
  "const"
  "var"
] @keyword

((local_var
  name: (identifier) @variable.builtin)
  (#any-of? @variable.builtin "this" "super"))

; Brackets
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(parameter_list
  "|" @punctuation.bracket)

; Delimiters
[
  ";"
  "."
  ","
  ":"
] @punctuation.delimiter
