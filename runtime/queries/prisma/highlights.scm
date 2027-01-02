(variable) @variable

(statement_block
  (assignment_expression
    (variable) @property))

[
  "datasource"
  "generator"
] @keyword

[
  "type"
  "enum"
  "model"
  "view"
] @keyword.type

(comment) @comment @spell

(developer_comment) @comment.documentation @spell

(call_expression) @function.call

[
  "@"
  (attribute)
] @attribute

(attribute
  (call_expression) @attribute)

(block_attribute_declaration
  (call_expression) @attribute)

(arguments) @property

(column_type) @type

(maybe) @operator

(enumeral) @constant

(column_declaration
  (identifier) @variable.member)

(string) @string

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

"=" @operator
