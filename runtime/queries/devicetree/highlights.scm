(comment) @comment @spell

[
  (preproc_include)
  (dtsi_include)
] @keyword.import

"#define" @keyword.directive.define

[
  (memory_reservation)
  (file_version)
] @attribute

[
  (string_literal)
  (byte_string_literal)
  (system_lib_string)
] @string

(integer_literal) @number

(identifier) @variable

(preproc_def
  name: (identifier) @constant.macro)

(preproc_function_def
  name: (identifier) @function.macro)

(node
  (identifier) @module)

(property
  (identifier) @property)

(node
  label: (_) @label)

(call_expression
  (identifier) @function.macro)

(reference) @label ; referencing labeled_item.identifier

(reference
  (identifier) @label)

(unit_address) @constant

"=" @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "<"
  ">"
] @punctuation.bracket

[
  ";"
  ":"
  ","
  "@"
] @punctuation.delimiter
