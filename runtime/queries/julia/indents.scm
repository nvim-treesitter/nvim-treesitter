[
  (struct_definition)
  (macro_definition)
  (function_definition)
  (compound_statement)
  (if_statement)
  (try_statement)
  (for_statement)
  (while_statement)
  (let_statement)
  (quote_statement)
  (do_clause)
  (assignment)
  (for_binding)
  (call_expression)
  (parenthesized_expression)
  (tuple_expression)
  (comprehension_expression)
  (matrix_expression)
  (vector_expression)
  (argument_list)
  (curly_expression)
] @indent

[
  "end"
  ")"
  "]"
  "}"
  (else_clause)
  (elseif_clause)
  (catch_clause)
  (finally_clause)
] @outdent

; align with the first argument
(argument_list
  .
  "("
  .
  (_) @anchor) @align

(curly_expression
  .
  "{"
  .
  (_) @anchor) @align

(block_comment) @opaque

; unfinished code
(ERROR
  [
    "begin"
    "do"
    "try"
    "finally"
    "quote"
    "("
    "["
  ] @indent @extend)

(ERROR
  [
    "function"
    "macro"
    "struct"
    "module"
    "if"
    "elseif"
    "while"
    "for"
    "let"
  ]
  .
  (_) @indent @extend)

(ERROR
  "else" @indent @outdent @extend)
