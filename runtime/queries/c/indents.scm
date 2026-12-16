[
  (compound_statement)
  (field_declaration_list)
  (enumerator_list)
  (initializer_list)
  (case_statement)
  (init_declarator)
  (expression_statement)
  (parenthesized_expression)
  (parameter_list)
  (argument_list)
] @indent

[
  "}"
  ")"
  (labeled_statement)
] @outdent

; a string continued with "\" must not be indented (cancels the scope of the declarator)
(init_declarator
  value: (string_literal)) @outdent

; bodies without braces
(if_statement
  consequence: (_) @indent
  (#not-kind-eq? @indent "compound_statement")
  (#set! scope "header"))

; a new line between such a body and its "else" continues the body
(if_statement
  consequence: (_) @extend
  (#not-kind-eq? @extend "compound_statement")
  alternative: (_))

(else_clause
  (_) @indent
  (#not-kind-eq? @indent "compound_statement")
  (#not-kind-eq? @indent "if_statement")
  (#set! scope "header"))

(while_statement
  body: (_) @indent
  (#not-kind-eq? @indent "compound_statement")
  (#set! scope "header"))

(for_statement
  body: (_) @indent
  (#not-kind-eq? @indent "compound_statement")
  (#set! scope "header"))

(do_statement
  body: (_) @indent
  (#not-kind-eq? @indent "compound_statement")
  (#set! scope "header"))

; align with the first parameter or argument
(parameter_list
  .
  "("
  .
  (_) @anchor) @align

(argument_list
  .
  "("
  .
  (_) @anchor) @align

(ERROR
  "("
  .
  (_) @anchor) @align

[
  "#define"
  "#ifdef"
  "#ifndef"
  "#elif"
  "#if"
  "#else"
  "#endif"
] @indent.zero

[
  (comment)
  (string_literal)
  (preproc_arg)
] @opaque

; unfinished code
(ERROR
  [
    "{"
    "("
  ] @indent @extend)
