(identifier) @variable

(property_identifier
  "."
  .
  (identifier) @variable.member)

[
  (let_keyword)
  (sub_operator)
  (to_operator)
] @keyword

(function_call
  (identifier) @function.call)

(datatable_function) @function.call

(to_scalar_function) @function.builtin

(typed_parameter
  (identifier) @variable.parameter)

[
  (binary_operator)
  (compound_keywords)
  (operator)
  (range_operator)
  (join_operator)
  (mv_apply_operator)
  (sort_keyword)
  (between_function)
  (type_cast_function)
  "not"
] @keyword.operator

(string) @string

(number) @number

(bool) @boolean

(null) @constant.builtin

(comment) @comment @spell

(type) @type.builtin

(join_types) @keyword.modifier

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
  (pipe)
] @punctuation.delimiter
