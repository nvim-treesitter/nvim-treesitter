[
  (entity_declaration)
  (architecture_definition)
  (component_declaration)
  (package_declaration)
  (package_definition)
  (process_statement)
  (if_statement_block)
  (case_statement)
  (for_generate_statement)
  (if_generate_statement)
  (block_statement)
] @match.scope

(loop_statement) @match.scope.loop

(subprogram_definition) @match.scope.function

(entity_declaration
  "entity" @match)

(architecture_definition
  "architecture" @match)

(component_declaration
  "component" @match)

(package_declaration
  "package" @match)

(process_statement
  "process" @match)

(if_statement
  "if" @match)

(elsif_statement
  "elsif" @match)

(else_statement
  "else" @match)

(case_expression
  "case" @match)

(when_element
  "when" @match)

(for_loop
  "for" @match @match.loop)

(while_loop
  "while" @match @match.loop)

(loop_body
  "loop" @match.loop)

(generate_body
  "generate" @match)

(function_specification
  "function" @match @match.function)

(procedure_specification
  "procedure" @match @match.function)

(sequential_block
  "begin" @match)

(concurrent_block
  "begin" @match)

[
  (end_entity)
  (end_architecture)
  (end_component)
  (end_package)
  (end_process)
  (end_if)
  (end_case)
  (end_generate)
] @match

(subprogram_end) @match @match.function

(end_loop) @match @match.loop

(exit_statement
  "exit" @match.loop)

(next_statement
  "next" @match.loop)

(return_statement
  "return" @match.function)

(if_generate
  "if" @match)
