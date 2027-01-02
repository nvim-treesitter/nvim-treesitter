; Variables
[
  (identifier)
  (global_variable)
] @variable

; Keywords
[
  "alias"
  "begin"
  "do"
  "end"
  "ensure"
  "rescue"
  "then"
  "undef"
  "BEGIN"
  "END"
] @keyword

[
  "class"
  "module"
] @keyword.type

[
  "return"
  "yield"
] @keyword.return

[
  "and"
  "or"
  "in"
  "not"
  "defined?"
] @keyword.operator

[
  "def"
  "->"
] @keyword.function

(method
  "end" @keyword.function)

(singleton_method
  "end" @keyword.function)

[
  "case"
  "else"
  "elsif"
  "if"
  "unless"
  "when"
  "then"
] @keyword.conditional

(in_clause
  "in" @keyword.conditional)

(if
  "end" @keyword.conditional)

[
  "for"
  "until"
  "while"
  "break"
  "redo"
  "next"
] @keyword.repeat

(in
  "in" @keyword.repeat)

(constant) @constant

((identifier) @keyword.modifier
  (#any-of? @keyword.modifier "private" "protected" "public"))

[
  "rescue"
  "ensure"
  "retry"
] @keyword.exception

; Function calls
(call
  receiver: (constant)? @type
  method: [
    (identifier)
    (constant)
  ] @function.call)

(call
  receiver: (_)
  method: [
    (identifier)
    (constant)
  ] @function.method.call)

(program
  (call
    (identifier) @keyword.import)
  (#any-of? @keyword.import "require" "require_relative" "load"))

(class
  name: (constant) @type)

(module
  name: (constant) @type)

(superclass
  (constant) @type)

; Identifiers
[
  (class_variable)
  (instance_variable)
] @variable.member

((identifier) @constant.builtin
  (#any-of? @constant.builtin
    "__callee__" "__dir__" "__method__" "__ENCODING__" "__FILE__" "__LINE__"))

((identifier) @function.builtin
  (#any-of? @function.builtin
    "attr_reader" "attr_writer" "attr_accessor" "module_function" "__id__" "__send__" "raise" "fail"
    "catch" "throw"))

((call
  !receiver
  method: (identifier) @function.builtin)
  (#any-of? @function.builtin "include" "extend" "prepend" "refine" "using"))

((constant) @type
  (#not-lua-match? @type "^[A-Z0-9_]+$"))

; Function definitions (after the patterns for constants, since `def Integer(x)` is valid)
(method
  name: [
    (identifier)
    (constant)
  ] @function)

(singleton_method
  name: [
    (identifier)
    (constant)
  ] @function.method)

(setter
  (identifier) @function.method)

(alias
  (identifier) @function.method)

; in a class or module, but also in `Struct.new do … end`
(body_statement
  (method
    name: [
      (identifier)
      (constant)
    ] @function.method))

; `private def foo`
(argument_list
  (method
    name: [
      (identifier)
      (constant)
    ] @function.method))

[
  (self)
  (super)
] @variable.builtin

(method_parameters
  (identifier) @variable.parameter)

(lambda_parameters
  (identifier) @variable.parameter)

(block_parameters
  (identifier) @variable.parameter)

(splat_parameter
  (identifier) @variable.parameter)

(hash_splat_parameter
  (identifier) @variable.parameter)

(optional_parameter
  (identifier) @variable.parameter)

(destructured_parameter
  (identifier) @variable.parameter)

(block_parameter
  (identifier) @variable.parameter)

(keyword_parameter
  (identifier) @variable.parameter)

; Literals
[
  (string_content)
  (heredoc_content)
  "\""
  "`"
] @string

[
  (heredoc_beginning)
  (heredoc_end)
] @label

[
  (bare_symbol)
  (simple_symbol)
  (hash_key_symbol)
] @string.special.symbol

(bare_symbol
  (string_content) @string.special.symbol)

(delimited_symbol
  ":\"" @string.special.symbol
  (string_content) @string.special.symbol
  "\"" @string.special.symbol)

(regex
  (string_content) @string.regexp)

(escape_sequence) @string.escape

(integer) @number

(float) @number.float

[
  (true)
  (false)
] @boolean

(nil) @constant.builtin

(comment) @comment @spell

((program
  .
  (comment) @keyword.directive @nospell)
  (#lua-match? @keyword.directive "^#!/"))

(program
  (comment)+ @comment.documentation
  .
  (class))

(module
  (comment)+ @comment.documentation
  .
  (body_statement
    .
    [
      (class)
      (method)
      (module)
    ]))

(class
  (comment)+ @comment.documentation
  .
  (body_statement
    .
    [
      (class)
      (method)
      (module)
    ]))

(body_statement
  (comment)+ @comment.documentation
  .
  (method))

; Operators
[
  "!"
  "="
  "=="
  "==="
  "<=>"
  ">>"
  "<<"
  ">"
  "<"
  ">="
  "<="
  "**"
  "*"
  "/"
  "%"
  "+"
  "-"
  "&"
  "|"
  "^"
  "&&"
  "||"
  "||="
  "&&="
  "!="
  "%="
  "+="
  "-="
  "*="
  "/="
  "=~"
  "!~"
  ".."
  "..."
] @operator

[
  ","
  ";"
  "."
  ":"
  "&."
  "::"
  "=>"
] @punctuation.delimiter

; pattern and rescue bindings
[
  (as_pattern
    "=>" @operator)
  (exception_variable
    "=>" @operator)
  (match_pattern
    "=>" @operator)
]

; unpacking and variadic parameters
[
  (splat_parameter
    "*" @punctuation.special)
  (splat_argument
    "*" @punctuation.special)
  (rest_assignment
    "*" @punctuation.special)
  (hash_splat_parameter
    "**" @punctuation.special)
  (hash_splat_argument
    "**" @punctuation.special)
  (hash_splat_nil
    "**" @punctuation.special)
  (block_parameter
    "&" @punctuation.special)
  (block_argument
    "&" @punctuation.special)
]

; `def f(...) = g(...)`
[
  (forward_parameter
    "..." @variable.parameter.builtin)
  (forward_argument
    "..." @variable.parameter.builtin)
]

(regex
  "/" @punctuation.bracket)

(conditional
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "%w("
  "%i("
] @punctuation.bracket

(block_parameters
  "|" @punctuation.bracket)

(interpolation
  "#{" @punctuation.special
  "}" @punctuation.special)
