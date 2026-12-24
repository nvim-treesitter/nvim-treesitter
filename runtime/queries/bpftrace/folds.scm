[
  (config_block)
  (c_preproc)
  (c_preproc_block)
  (c_enum)
  (c_struct)
  (c_union)
  (macro_definition)
  (action_block)
  (if_statement)
  (if_expression)
  (while_statement)
  (unroll_statement)
  (for_statement)
  (block_expression)
  (arguments)
  (macro_parameters)
  (tuple_expression)
  (record_expression)
  (indexes_list)
] @fold

(import_statement)+ @fold

[
  (block_comment)+
  (line_comment)+
] @fold
