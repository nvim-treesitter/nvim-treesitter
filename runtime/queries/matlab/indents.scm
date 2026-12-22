[
  (arguments_statement)
  (if_statement)
  (for_statement)
  (while_statement)
  (switch_statement)
  (try_statement)
  (function_definition)
  (class_definition)
  (enumeration)
  (events)
  (methods)
  (properties)
] @indent

[
  "end"
  "elseif"
  "else"
  "case"
  "otherwise"
  "catch"
] @outdent

; the rows of a matrix or cell are aligned with the first row
(matrix
  .
  "["
  .
  (row) @anchor) @align

(cell
  .
  "{"
  .
  (row) @anchor) @align

(parenthesis
  .
  "("
  .
  (_) @anchor) @align

(comment) @opaque
