[
  (module)
  (submodule)
  (program)
  (interface)
  (derived_type_definition)
  (if_statement)
  (select_case_statement)
  (select_type_statement)
  (where_statement)
  (associate_statement)
  (block_construct)
  (preproc_if)
  (preproc_ifdef)
] @match.scope

(do_loop) @match.scope.loop

[
  (subroutine)
  (function)
] @match.scope.function

[
  "#if"
  "#ifdef"
  "#ifndef"
  "#elif"
  "#else"
  "#endif"
] @match

(module_statement
  "module" @match)

(submodule_statement
  "submodule" @match)

(program_statement
  "program" @match)

(interface_statement
  "interface" @match)

(subroutine_statement
  "subroutine" @match @match.function)

(function_statement
  "function" @match @match.function)

(derived_type_statement
  "type" @match)

(if_statement
  "if" @match)

(elseif_clause
  [
    "else"
    "elseif"
  ] @match)

(else_clause
  "else" @match)

(do_statement
  "do" @match @match.loop)

(select_case_statement
  [
    "select"
    "selectcase"
  ] @match)

(case_statement
  "case" @match)

(where_statement
  "where" @match)

(elsewhere_clause
  "elsewhere" @match)

(associate_statement
  "associate" @match)

(block_construct
  "block" @match)

[
  (end_module_statement)
  (end_submodule_statement)
  (end_program_statement)
  (end_interface_statement)
  (end_type_statement)
  (end_if_statement)
  (end_select_statement)
  (end_where_statement)
  (end_associate_statement)
  (end_block_construct_statement)
] @match

[
  (end_subroutine_statement)
  (end_function_statement)
] @match @match.function

(end_do_loop_statement) @match @match.loop

(keyword_statement
  [
    "exit"
    "cycle"
  ] @match.loop)

(keyword_statement
  "return" @match.function)
