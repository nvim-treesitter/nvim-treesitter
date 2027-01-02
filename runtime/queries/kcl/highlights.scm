(identifier) @variable

(import_stmt
  (dotted_name
    (identifier) @module))

(import_stmt
  (dotted_name
    (identifier) @module)
  (identifier) @module)

(basic_type) @type.builtin

(schema_type
  (dotted_name
    (identifier) @type))

(schema_type
  (dotted_name
    (identifier) @module
    (identifier) @type))

(schema_expr
  (identifier) @type)

(protocol_stmt
  (identifier) @type)

(rule_stmt
  (identifier) @type)

(schema_stmt
  (identifier) @type)

(lambda_expr
  (typed_parameter
    (identifier) @variable.parameter))

(lambda_expr
  (identifier) @variable.parameter)

(selector_expr
  (select_suffix
    (identifier) @variable.member))

(config_entry
  .
  (identifier) @property)

(schema_expr
  (config_expr
    (config_entries
      (config_entry
        .
        (identifier) @variable.member))))

(schema_stmt
  body: (block
    (assign_stmt
      .
      (dotted_name
        (identifier) @variable.member))))

(protocol_stmt
  (block
    (assign_stmt
      .
      (dotted_name
        (identifier) @variable.member))))

(optional_attribute_declaration
  .
  (identifier) @variable.member)

(comment) @comment @spell

(string) @string

(escape_sequence) @string.escape

(schema_stmt
  body: (block
    .
    (string
      (string_content) @string.documentation)))

(decorator
  (identifier) @attribute)

(call_expr
  function: (identifier) @function.call)

(call_expr
  function: (selector_expr
    (select_suffix
      (identifier) @function.method.call)))

(integer) @number

(float) @number.float

[
  (true)
  (false)
] @boolean

[
  (none)
  (undefined)
] @constant.builtin

"for" @keyword.repeat

[
  "elif"
  "else"
  "if"
] @keyword.conditional

"lambda" @keyword.function

(quant_op) @keyword.operator

[
  "protocol"
  "rule"
  "schema"
  "type"
] @keyword.type

"assert" @keyword.debug

[
  "as"
  "import"
] @keyword.import

[
  "check"
  "mixin"
] @keyword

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
  "?."
  "?"
  "->"
] @punctuation.delimiter

"?:" @punctuation.special

(interpolation
  "${" @punctuation.special
  "}" @punctuation.special)

[
  "+"
  "-"
  "*"
  "**"
  "/"
  "//"
  "%"
  "<<"
  ">>"
  "&"
  "|"
  "^"
  "<"
  ">"
  "~"
  "<="
  ">="
  "=="
  "!="
  "="
  "+="
  "-="
  "*="
  "**="
  "/="
  "//="
  "%="
  "<<="
  ">>="
  "&="
  "^="
] @operator

"@" @attribute

[
  "and"
  "or"
  "not"
  "in"
  "is"
  "not in"
  "is not"
] @keyword.operator

(as_expr
  "as" @keyword.operator)

(for_in_clause
  "in" @keyword.repeat)

(quant_expr
  "in" @keyword.repeat)

; second argument is a regex in all regex functions with at least two arguments
(call_expr
  function: (selector_expr
    (identifier) @_regex)
  arguments: (argument_list
    (_)
    .
    (string
      (string_content) @string.regexp))
  (#eq? @_regex "regex"))

; first argument is a regex in 'regex.compile' function
(call_expr
  function: (selector_expr
    (identifier) @_regex
    (select_suffix
      (identifier) @_fn
      (#eq? @_fn "compile")))
  arguments: (argument_list
    .
    (string
      (string_content) @string.regexp))
  (#eq? @_regex "regex"))
