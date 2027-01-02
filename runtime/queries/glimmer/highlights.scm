; === Tag Names ===
; Tags that start with a lower case letter are HTML tags
; We'll also use this highlighting for named blocks (which start with `:`)
((tag_name) @tag
  (#lua-match? @tag "^:?[%l]"))

; Tags that start with a capital letter are Glimmer components
((tag_name) @constructor
  (#lua-match? @constructor "^%u"))

(attribute_name) @tag.attribute

(string_literal) @string

(number_literal) @number

(boolean_literal) @boolean

(concat_statement) @string

; === Identifiers ===
(identifier) @variable

; === Block Statements ===
; Blocks are components unless they are one of the builtin helpers below
(block_statement_start
  path: (identifier) @function.call)

(block_statement_end
  path: (identifier) @function.call)

([
  (block_statement_start
    path: (identifier) @keyword.conditional)
  (block_statement_end
    path: (identifier) @keyword.conditional)
]
  (#any-of? @keyword.conditional "if" "unless"))

([
  (block_statement_start
    path: (identifier) @keyword.repeat)
  (block_statement_end
    path: (identifier) @keyword.repeat)
]
  (#any-of? @keyword.repeat "each" "each-in"))

([
  (block_statement_start
    path: (identifier) @keyword)
  (block_statement_end
    path: (identifier) @keyword)
]
  (#any-of? @keyword "let" "in-element"))

((mustache_statement
  (identifier) @keyword.conditional)
  (#lua-match? @keyword.conditional "else"))

; == Mustache Statements ===
[
  "{{"
  "{{~"
  "{{#"
  "{{~#"
  "{{/"
  "{{~/"
  "}}"
  "~}}"
] @punctuation.special

(sub_expression
  [
    "("
    ")"
  ] @punctuation.bracket)

(path_expression
  "." @punctuation.delimiter)

; An identifier in a mustache expression is a variable
((mustache_statement
  [
    (path_expression
      (identifier) @variable)
    (identifier) @variable
  ])
  (#not-any-of? @variable "yield" "outlet" "this" "else"))

; As are arguments in a block statement
(block_statement_start
  argument: [
    (path_expression
      (identifier) @variable)
    (identifier) @variable
  ])

; As is an identifier in a block param
(block_params
  (identifier) @variable)

; As are helper arguments
((helper_invocation
  argument: [
    (path_expression
      (identifier) @variable)
    (identifier) @variable
  ])
  (#not-eq? @variable "this"))

; Identifiers after a dot are members
(path_expression
  "."
  .
  (identifier) @variable.member)

; `this` should be highlighted as a built-in variable
((identifier) @variable.builtin
  (#eq? @variable.builtin "this"))

; If the identifier is just "yield" or "outlet", it's a keyword
((mustache_statement
  (identifier) @keyword)
  (#any-of? @keyword "yield" "outlet"))

; Helpers are functions
((helper_invocation
  helper: [
    (path_expression
      (identifier) @function.call)
    (identifier) @function.call
  ])
  (#not-any-of? @function.call "if" "unless" "else" "yield"))

((helper_invocation
  helper: (identifier) @keyword.conditional)
  (#any-of? @keyword.conditional "if" "unless" "else"))

; {{else if x}}
((helper_invocation
  helper: (identifier) @_else
  .
  argument: (identifier) @keyword.conditional)
  (#eq? @_else "else")
  (#any-of? @keyword.conditional "if" "unless"))

((helper_invocation
  helper: (identifier) @keyword)
  (#eq? @keyword "yield"))

(hash_pair
  key: (identifier) @property)

(comment_statement) @comment @spell

(attribute_node
  "=" @operator)

(hash_pair
  "=" @operator)

(block_params
  "as" @keyword)

((block_statement_start
  path: (identifier) @_path
  (block_params
    "as" @keyword.repeat))
  (#any-of? @_path "each" "each-in"))

(block_params
  "|" @punctuation.bracket)

[
  "<"
  ">"
  "</"
  "/>"
] @tag.delimiter
