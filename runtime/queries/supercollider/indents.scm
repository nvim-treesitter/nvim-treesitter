[
  (function_block)
  (binary_expression)
  (collection)
  (indexed_collection)
  (parameter_call_list)
  (function_call)
  (class_def)
  (classvar)
  (const)
  (instance_var)
  (variable_definition)
  (variable_definition_sequence
    (variable_definition))
  (return_statement)
] @indent

[
  (parameter_call_list
    (_))
  ")"
  "}"
  "]"
] @outdent

; for auto-indent while typing
(ERROR
  "{") @indent

(ERROR
  "}") @outdent

(ERROR
  "[") @indent

(ERROR
  "]") @outdent

[
  (block_comment)
  (line_comment)
] @opaque
