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

[
  (block_comment)
  (command_literal)
  (prefixed_string_literal)
  (string_literal)
] @opaque

; Markdown in documentation is not reindented
[
  (prefixed_string_literal)
  (string_literal)
] @indent.no-injection

; unfinished code
; (brackets that are not closed before the next statement are closed with an empty token)
([
  ")"
  "]"
  "}"
] @extend
  (#eq? @extend ""))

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
  [
    "else"
    "catch"
  ] @indent @outdent @extend)

(ERROR
  [
    (else_clause
      "else" @indent @extend)
    (elseif_clause
      "elseif"
      .
      (_) @indent @extend)
    (catch_clause
      "catch" @indent @extend)
    (finally_clause
      "finally" @indent @extend)
  ])

; `catch e` (the variable can be parsed as the first node of the block)
(ERROR
  (catch_clause
    [
      (identifier) @indent @extend
      (block
        .
        (_) @indent @extend)
    ]) @_catch
  (#lua-match? @_catch "^catch[ \t]+[^%s#]"))
