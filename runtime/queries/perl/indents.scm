[
  (anonymous_array_expression)
  (anonymous_hash_expression)
  (block)
  (function_call_expression)
  (method_call_expression)
  (parenthesized_expression)
  (signature)
] @indent

; continuation lines of a statement (method chains, postfix conditions)
(expression_statement
  [
    (array_element_expression)
    (hash_element_expression)
    (method_call_expression)
    (postfix_conditional_expression)
    (postfix_for_expression)
    (postfix_loop_expression)
  ]) @indent

(assignment_expression
  right: [
    (array_element_expression)
    (hash_element_expression)
    (method_call_expression)
  ]) @indent

[
  ")"
  "]"
  "}"
] @outdent

; the closing delimiter of a pattern over several lines
(_
  (regexp_content)
  .
  "'" @outdent)

; heredocs, documentation and multi-line patterns are not code
[
  (comment)
  (heredoc_content)
  (pod)
  (regexp_content)
  (string_content)
] @opaque

; unfinished code
(ERROR
  [
    "("
    "["
    "{"
  ] @indent @extend)

; (the first line of a heredoc has no text before it)
(heredoc_content) @indent.zero
