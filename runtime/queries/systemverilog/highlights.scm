; Keywords
[
  "begin"
  "end"
  "generate"
  "endgenerate"
  "config"
  "endconfig"
  "extends"
  "implements"
  "parameter"
  "localparam"
  "defparam"
  "assign"
  "modport"
  "default"
  "alias"
  "posedge"
  "negedge"
  "bind"
  "coverpoint"
  "cross"
  "force"
  "release"
  "timeunit"
  "timeprecision"
  "sequence"
  "endsequence"
  "property"
  "endproperty"
  "clocking"
  "endclocking"
  "specify"
  "endspecify"
  "constraint"
  "unique"
  "disable"
  "genvar"
  "initial"
  "final"
  (bins_keyword)
  (always_keyword)
] @keyword

[
  (module_keyword)
  "endmodule"
  "class"
  "endclass"
  "interface"
  "endinterface"
  "enum"
  "struct"
  "union"
  "typedef"
  "type"
  "program"
  "endprogram"
  "package"
  "endpackage"
  "checker"
  "endchecker"
  "nettype"
  "covergroup"
  "endgroup"
  "primitive"
  "endprimitive"
] @keyword.type

[
  "function"
  "endfunction"
  "task"
  "endtask"
] @keyword.function

[
  "fork"
  "join"
  "join_none"
  "join_any"
  "wait"
  "wait_order"
] @keyword.coroutine

"return" @keyword.return

[
  "for"
  "foreach"
  "repeat"
  "forever"
  "do"
  "while"
  "break"
  "continue"
] @keyword.repeat

; for
(loop_generate_construct
  (generate_block
    [
      "begin"
      "end"
    ] @keyword.repeat))

; foreach
(loop_statement
  (statement
    (statement_item
      (seq_block
        [
          "begin"
          "end"
        ] @keyword.repeat))))

; repeat forever while
(loop_statement
  (statement_or_null
    (statement
      (statement_item
        (seq_block
          [
            "begin"
            "end"
          ] @keyword.repeat)))))

[
  "if"
  "else"
  "iff"
  (case_keyword)
  "endcase"
] @keyword.conditional

[
  (case_item
    "default" @keyword.conditional)
  (case_inside_item
    "default" @keyword.conditional)
  (case_pattern_item
    "default" @keyword.conditional)
  (case_generate_item
    "default" @keyword.conditional)
]

[
  "="
  "-"
  "+"
  "/"
  "*"
  "^"
  "&"
  "|"
  "&&"
  "||"
  "<="
  "=="
  "!="
  "==="
  "!=="
  "-:"
  "<"
  ">"
  ">="
  "%"
  ">>"
  "<<"
  "|="
  "|=>"
  "|->"
  ">>>"
  "<<<"
  "->>"
  "->"
  "=>"
  "*>"
  (unary_operator)
  (inc_or_dec_operator)
  (queue_dimension)
] @operator

[
  (package_import_item
    "*" @character.special)
  (event_control
    "*" @character.special)
  ".*" @character.special
]

[
  "#"
  "##"
  "##[*]"
  "##[+]"
  "@"
] @punctuation.special

[
  ";"
  "::"
  ","
  "."
  ":"
] @punctuation.delimiter

(conditional_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

[
  "["
  "]"
  "("
  ")"
  "{"
  "}"
  "'{"
] @punctuation.bracket

[
  "or"
  "and"
  "inside"
] @keyword.operator

[
  "input"
  "output"
  "inout"
  "signed"
  "unsigned"
  "automatic"
  "static"
  "pure"
  "rand"
  "randc"
  "const"
  "ref"
  (class_item_qualifier)
  (dpi_function_import_property)
  (dpi_task_import_property)
  "virtual"
  "extern"
  "tagged"
  "global"
] @keyword.modifier

(tagged_union_expression
  "tagged" @keyword.operator)

(pattern
  "tagged" @keyword)

; "unique" is also a constraint
(unique_priority
  _ @keyword.modifier)

[
  "assert"
  "assume"
  "cover"
  "expect"
] @keyword.debug

[
  "include"
  "import"
  "`include"
  "export"
] @keyword.import

[
  (one_line_comment)
  (block_comment)
] @comment @spell

(attribute_instance) @attribute

(attribute_instance
  (attr_spec
    (simple_identifier) @property))

[
  (integral_number)
  (unbased_unsized_literal)
  (unsigned_number)
  "1step"
  (time_unit)
] @number

(fixed_point_number) @number.float

[
  (net_type)
  (integer_vector_type)
  (integer_atom_type)
  (non_integer_type)
  "string"
  "void"
  "event"
  "interconnect"
] @type.builtin

(data_type
  (simple_identifier) @type)

; modport of a virtual interface
(data_type
  "."
  .
  (simple_identifier) @variable.member)

; variable
(list_of_variable_decl_assignments
  (variable_decl_assignment
    name: (simple_identifier) @variable))

(hierarchical_identifier
  (simple_identifier) @variable)

port_name: (simple_identifier) @variable

(port
  (simple_identifier) @variable)

(list_of_port_identifiers
  (simple_identifier) @variable)

(net_lvalue
  (simple_identifier) @variable)

(net_decl_assignment
  (simple_identifier) @variable)

; variable.member
(hierarchical_identifier
  (simple_identifier)
  (simple_identifier) @variable.member)

(select
  (simple_identifier) @variable.member)

(named_port_connection
  port_name: (simple_identifier) @variable.member)

(coverage_option
  (simple_identifier) @variable.member)

; variable.builtin
(method_call_body
  arguments: (list_of_arguments
    (expression) @variable.builtin
    (#eq? @variable.builtin "this")))

[
  (implicit_class_handle)
  "super"
] @variable.builtin

; variable.parameter
(tf_port_item
  (simple_identifier) @variable.parameter)

(sequence_port_item
  (simple_identifier) @variable.parameter)

(property_port_item
  (simple_identifier) @variable.parameter)

(named_parameter_assignment
  (simple_identifier) @variable.parameter)

(parameter_declaration
  (list_of_param_assignments
    (param_assignment
      (simple_identifier) @variable.parameter)))

(local_parameter_declaration
  (list_of_param_assignments
    (param_assignment
      (simple_identifier) @constant)))

; function builtin
[
  (simulation_control_task)
  (system_tf_identifier)
  (severity_system_task)
  (randomize_call)
  (array_or_queue_method_name)
  "new"
] @function.builtin

[
  (class_new
    "new" @keyword.operator)
  (dynamic_array_new
    "new" @keyword.operator)
]

; enum members
(enum_name_declaration
  .
  (simple_identifier) @constant)

; fields in '{a: 1}
(assignment_pattern
  (simple_identifier) @variable.member)

; declaration
(task_body_declaration
  .
  name: (simple_identifier) @function)

(function_body_declaration
  .
  name: (simple_identifier) @function)

(function_body_declaration
  .
  (data_type_or_void)
  name: (simple_identifier) @function)

(clocking_declaration
  .
  name: (simple_identifier) @constructor)

(sequence_declaration
  .
  name: (simple_identifier) @constructor)

(property_declaration
  .
  name: (simple_identifier) @constructor)

(class_declaration
  .
  name: (simple_identifier) @type)

(interface_class_declaration
  .
  name: (simple_identifier) @type)

(covergroup_declaration
  .
  name: (simple_identifier) @type)

(package_declaration
  .
  name: (simple_identifier) @module)

(checker_declaration
  .
  name: (simple_identifier) @constructor)

(interface_declaration
  .
  [
    (simple_identifier) @type
    (interface_nonansi_header
      (simple_identifier) @type)
    (interface_ansi_header
      (simple_identifier) @type)
  ])

(module_declaration
  .
  [
    (simple_identifier) @constructor
    (module_nonansi_header
      (simple_identifier) @constructor)
    (module_ansi_header
      (simple_identifier) @constructor)
  ])

(program_declaration
  .
  [
    (simple_identifier) @constructor
    (program_nonansi_header
      (simple_identifier) @constructor)
    (program_ansi_header
      (simple_identifier) @constructor)
  ])

; end labels (`endmodule : name`)
; A capture followed by an optional node keeps the match pending (and all later captures
; waiting) until the parent ends, so the optional part is a separate pattern.
[
  (task_body_declaration
    ":"
    .
    (simple_identifier) @label .)
  (function_body_declaration
    ":"
    .
    (simple_identifier) @label .)
  (clocking_declaration
    ":"
    .
    (simple_identifier) @label .)
  (sequence_declaration
    ":"
    .
    (simple_identifier) @label .)
  (property_declaration
    ":"
    .
    (simple_identifier) @label .)
  (class_declaration
    ":"
    .
    (simple_identifier) @label .)
  (interface_class_declaration
    ":"
    .
    (simple_identifier) @label .)
  (covergroup_declaration
    ":"
    .
    (simple_identifier) @label .)
  (package_declaration
    ":"
    .
    (simple_identifier) @label .)
  (checker_declaration
    ":"
    .
    (simple_identifier) @label .)
  (interface_declaration
    ":"
    .
    (simple_identifier) @label .)
  (module_declaration
    ":"
    .
    (simple_identifier) @label .)
  (program_declaration
    ":"
    .
    (simple_identifier) @label .)
]

(generate_block
  name: (simple_identifier) @label)

; function.call
(method_call_body
  name: (simple_identifier) @function.call)

(method_call
  "."
  (method_call_body
    name: (simple_identifier) @function.method.call))

(tf_call
  (hierarchical_identifier
    (simple_identifier) @function.call .))

(tf_call
  (hierarchical_identifier
    "."
    (simple_identifier) @function.method.call .))

; instance
(module_instantiation
  instance_type: (simple_identifier) @constructor)

(name_of_instance
  instance_name: (simple_identifier) @module)

(sequence_instance
  (hierarchical_identifier
    (simple_identifier) @function.call .))

(udp_instantiation
  (simple_identifier) @constructor)

(interface_port_header
  interface_name: (simple_identifier) @type)

(interface_port_header
  modport_name: (simple_identifier) @variable.member)

; bind
(bind_directive
  (bind_target_scope
    (simple_identifier) @constructor))

(bind_target_instance
  (hierarchical_identifier
    (simple_identifier) @module))

; assertion
(concurrent_assertion_item
  (simple_identifier) @label)

; converge
(cover_point
  name: (simple_identifier) @label)

(cover_cross
  name: (simple_identifier) @label)

(list_of_cross_items
  (simple_identifier) @variable)

;package
(package_import_item
  .
  (simple_identifier) @module)

(package_import_item
  "::"
  .
  (simple_identifier) @variable)

; label
(seq_block
  (simple_identifier) @label)

(statement
  block_name: (simple_identifier) @label)

; dpi
(dpi_spec_string) @string

c_name: (c_identifier) @function

(dpi_import_export
  name: (simple_identifier) @function)

; type def
(class_type
  (simple_identifier) @type)

(task_prototype
  name: (simple_identifier) @function)

(function_prototype
  name: (simple_identifier) @function)

; methods
(class_method
  [
    (function_declaration
      (function_body_declaration
        name: (simple_identifier) @function.method))
    (task_declaration
      (task_body_declaration
        name: (simple_identifier) @function.method))
    (function_prototype
      name: (simple_identifier) @function.method)
    (task_prototype
      name: (simple_identifier) @function.method)
  ])

; out-of-block definition (`function void C::foo()`)
(function_body_declaration
  (class_scope)
  .
  name: (simple_identifier) @function.method)

(task_body_declaration
  (class_scope)
  .
  name: (simple_identifier) @function.method)

(type_assignment
  name: (simple_identifier) @type.definition)

(interface_class_type
  (simple_identifier) @type)

(package_scope
  (simple_identifier) @module)

(data_declaration
  (type_declaration
    type_name: (simple_identifier) @type.definition))

(net_declaration
  (simple_identifier) @type)

(net_declaration
  "interconnect"
  (simple_identifier) @variable)

(constraint_declaration
  (simple_identifier) @constructor)

; class or package in front of `::`
(method_call
  (primary
    (hierarchical_identifier
      (simple_identifier) @constructor))
  .
  "::")

(string_literal
  (quoted_string) @string)

; include
(include_statement
  (file_path_spec) @string.special.path)

; directive
[
  "`define"
  "`undef"
  (undefineall_compiler_directive)
] @keyword.directive.define

[
  "`default_nettype"
  (resetall_compiler_directive)
  "`timescale"
  "`ifdef"
  "`ifndef"
  "`elsif"
  "`endif"
  "`else"
] @keyword.directive

(include_compiler_directive
  [
    (quoted_string)
    (system_lib_string)
  ] @string)

(default_nettype_compiler_directive
  (default_nettype_value) @type.builtin)

(text_macro_definition
  (text_macro_name
    (simple_identifier) @constant.macro))

(text_macro_definition
  (text_macro_name
    (simple_identifier) @function.macro
    "("))

(text_macro_usage) @keyword.directive

(ifdef_condition
  (simple_identifier) @constant.macro)

(undefine_compiler_directive
  (simple_identifier) @constant.macro)
