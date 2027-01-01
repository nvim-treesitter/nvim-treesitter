[
  (module_declaration)
  (interface_declaration)
  (program_declaration)
  (package_declaration)
  (class_declaration)
  (seq_block)
  (par_block)
  (case_statement)
  (generate_region)
  (generate_block)
  (covergroup_declaration)
  (property_declaration)
  (sequence_declaration)
  (clocking_declaration)
  (checker_declaration)
  (config_declaration)
] @match.scope

((conditional_statement) @match.scope
  (#not-has-parent? @match.scope conditional_statement))

[
  (function_declaration)
  (task_declaration)
] @match.scope.function

(loop_statement) @match.scope.loop

(module_keyword) @match

(case_keyword) @match

(join_keyword) @match

(interface_ansi_header
  "interface" @match)

[
  "if"
  "else"
  "class"
  "package"
  "begin"
  "end"
  "fork"
  "generate"
  "endmodule"
  "endinterface"
  "endpackage"
  "endclass"
  "endcase"
  "endgenerate"
] @match

[
  "function"
  "task"
  "endfunction"
  "endtask"
] @match @match.function

(jump_statement
  [
    "break"
    "continue"
  ] @match.loop)

(jump_statement
  "return" @match.function)

(loop_statement
  [
    "for"
    "foreach"
    "while"
    "repeat"
    "forever"
    "do"
  ] @match @match.loop)
