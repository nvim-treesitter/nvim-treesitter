(function_statement
  "}" @outdent) @indent

(param_block
  [
    "param"
    "("
    ")"
  ] @outdent) @indent

(script_block_expression
  "}" @outdent) @indent

(statement_block
  "}" @outdent) @indent

(switch_body
  "}" @outdent) @indent

(array_expression
  ")" @outdent) @indent

(hash_literal_expression
  "}" @outdent) @indent

(class_statement
  "}" @outdent) @indent

(class_method_definition
  "}" @outdent) @indent

[
  (comment)
  (string_literal)
  (ERROR)
] @opaque
