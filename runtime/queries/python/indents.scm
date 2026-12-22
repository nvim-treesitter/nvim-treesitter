[
  (import_from_statement)
  (parenthesized_expression)
  (generator_expression)
  (list_comprehension)
  (set_comprehension)
  (dictionary_comprehension)
  (tuple_pattern)
  (list_pattern)
  (binary_operator)
  (lambda)
  (concatenated_string)
  (list)
  (dictionary)
  (set)
  (tuple)
  (argument_list)
  (parameters)
  (if_statement)
  (for_statement)
  (while_statement)
  (with_statement)
  (try_statement)
  (match_statement)
  (case_clause)
  (function_definition)
  (class_definition)
] @indent

; blocks end with their indentation
[
  (if_statement)
  (for_statement)
  (while_statement)
  (with_statement)
  (try_statement)
  (match_statement)
  (case_clause)
  (function_definition)
  (class_definition)
  (elif_clause)
  (else_clause)
  (except_clause)
  (finally_clause)
] @extend

[
  (return_statement)
  (break_statement)
  (continue_statement)
  (raise_statement)
] @extend.prevent-once

[
  ")"
  "]"
  "}"
  (elif_clause)
  (else_clause)
  (except_clause)
  (finally_clause)
] @outdent

; align with the first element (unless that is a collection that continues on the next lines)
(argument_list
  .
  "("
  .
  (_) @anchor) @align

(parameters
  .
  "("
  .
  (_) @anchor) @align

; (not in the condition of "if", where the aligned lines would line up with the block)
((parenthesized_expression
  .
  "("
  .
  (_) @anchor) @align
  (#not-has-parent? @align if_statement))

(tuple
  .
  "("
  .
  (_) @anchor
  (#not-kind-eq? @anchor "list" "dictionary" "set" "tuple")) @align

(list
  .
  "["
  .
  (_) @anchor
  (#not-kind-eq? @anchor "list" "dictionary" "set" "tuple")) @align

(dictionary
  .
  "{"
  .
  (_) @anchor
  (#not-kind-eq? @anchor "list" "dictionary" "set" "tuple")) @align

(set
  .
  "{"
  .
  (_) @anchor
  (#not-kind-eq? @anchor "list" "dictionary" "set" "tuple")) @align

; PEP 8: continuation lines in the header of a block get an extra level to distinguish them from
; the block, unless the closing bracket is on its own line
(function_definition
  parameters: (parameters) @indent.always
  (#lua-match? @indent.always "[^\n ]%)$"))

(class_definition
  superclasses: (argument_list) @indent.always
  (#lua-match? @indent.always "[^\n ]%)$"))

([
  (if_statement
    condition: (parenthesized_expression) @indent.always)
  (elif_clause
    condition: (parenthesized_expression) @indent.always)
  (while_statement
    condition: (parenthesized_expression) @indent.always)
]
  (#lua-match? @indent.always "[^\n ]%)$"))

(string) @opaque

; unfinished code
(ERROR
  [
    "("
    "["
    "{"
  ] @indent @extend)

(ERROR
  [
    "("
    "["
    "{"
  ]
  .
  (_) @anchor) @align @extend
