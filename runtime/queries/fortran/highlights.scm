; Variables
(identifier) @variable

; Preprocs
(preproc_directive) @keyword.directive

; Namespaces
(program_statement
  (name) @module)

(end_program_statement
  (name) @module)

(module_statement
  (name) @module)

(end_module_statement
  (name) @module)

(submodule_statement
  (name) @module)

(end_submodule_statement
  (name) @module)

; Includes
[
  "import"
  "include"
  "use"
] @keyword.import

(include_statement
  (filename) @string)

(included_items
  "only" @keyword.import)

(import_statement
  ","
  [
    "all"
    "none"
  ] @keyword.import)

; Keywords
[
  "associate"
  "block"
  "call"
  "common"
  "contains"
  "continue"
  "data"
  "default"
  "endassociate"
  "enumerator"
  "equivalence"
  "extends"
  "final"
  "generic"
  "goto"
  "implicit"
  "namelist"
  "quiet"
  "rank"
  "sequence"
  "stop"
  (none)
] @keyword

[
  "class"
  "enum"
  "endenum"
  "type"
  "endtype"
  "module"
  "endmodule"
  "submodule"
  "endsubmodule"
  "interface"
  "endinterface"
  "program"
  "endprogram"
] @keyword.type

(implicit_statement
  "type" @keyword)

(keyword_statement
  [
    "go"
    "to"
  ] @keyword)

; Types
(type_name) @type

(intrinsic_type) @type.builtin

; Qualifiers
[
  "abstract"
  "allocatable"
  "attributes"
  "automatic"
  "bind"
  "constant"
  "contiguous"
  "deferred"
  "device"
  "dimension"
  "external"
  "family"
  "global"
  "grid_global"
  "host"
  "initial"
  "intent"
  "intrinsic"
  "local"
  "local_init"
  "managed"
  "nopass"
  "non_intrinsic"
  "non_overridable"
  "optional"
  "parameter"
  "pass"
  "pinned"
  "pointer"
  "private"
  "property"
  "protected"
  "public"
  "save"
  "shared"
  "static"
  "target"
  "texture"
  "value"
  "volatile"
  (procedure_qualifier)
] @keyword.modifier

[
  "in"
  "inout"
  "out"
] @keyword.modifier

(use_statement
  [
    "intrinsic"
    "non_intrinsic"
  ] @keyword.import)

; Labels
[
  (statement_label)
  (statement_label_reference)
] @label

[
  "endfunction"
  "endprocedure"
  "endsubroutine"
  "function"
  "procedure"
  "subroutine"
] @keyword.function

[
  (operator
    "operator" @keyword.function)
  (assignment
    "assignment" @keyword.function)
]

(included_items
  [
    (operator
      "operator" @keyword.import)
    (assignment
      "assignment" @keyword.import)
  ])

[
  "result"
  "return"
] @keyword.return

; Functions
(function_statement
  (name) @function)

(end_function_statement
  (name) @function)

(subroutine_statement
  (name) @function)

(end_subroutine_statement
  (name) @function)

(module_procedure_statement
  (name) @function)

(end_module_procedure_statement
  (name) @function)

; type-bound procedures
(derived_type_procedures
  (procedure_statement
    [
      (method_name) @function.method
      (binding
        (binding_name
          (identifier) @function.method))
    ]))

(generic_statement
  (binding_list
    (binding_name
      (identifier) @function.method)))

(subroutine_call
  (identifier) @function.call)

[
  "close"
  "format"
  "open"
  "print"
  "read"
  "write"
] @function.builtin

; Exceptions
"error" @keyword.exception

; Conditionals
[
  "classis"
  "else"
  "elseif"
  "elsewhere"
  "endif"
  "endselect"
  "endwhere"
  "if"
  "selectcase"
  "selectrank"
  "selecttype"
  "then"
  "typeis"
  "where"
  (default)
] @keyword.conditional

; "rank" is also an attribute in declarations
(select_rank_statement
  "rank" @keyword.conditional)

(select_case_statement
  [
    "select"
    "case"
  ] @keyword.conditional)

(case_statement
  "case" @keyword.conditional)

(select_type_statement
  [
    "select"
    "type"
  ] @keyword.conditional)

(select_rank_statement
  "select" @keyword.conditional)

(end_select_statement
  "select" @keyword.conditional)

(type_statement
  [
    "type"
    "class"
    "is"
  ] @keyword.conditional)

(rank_statement
  "rank" @keyword.conditional)

; Repeats
[
  "do"
  "concurrent"
  "enddo"
  "endforall"
  "forall"
  "while"
  "cycle"
  "exit"
] @keyword.repeat

; "end" of spaced end statements (END IF, END DO, ...)
[
  (end_associate_statement
    "end" @keyword)
  (end_block_construct_statement
    "end" @keyword)
  (end_block_data_statement
    "end" @keyword)
  (end_coarray_critical_statement
    "end" @keyword)
  (end_coarray_team_statement
    "end" @keyword)
]

[
  (end_enum_statement
    "end" @keyword.type)
  (end_enumeration_type_statement
    "end" @keyword.type)
  (end_interface_statement
    "end" @keyword.type)
  (end_module_statement
    "end" @keyword.type)
  (end_submodule_statement
    "end" @keyword.type)
  (end_program_statement
    "end" @keyword.type)
  (end_type_statement
    "end" @keyword.type)
]

[
  (end_function_statement
    "end" @keyword.function)
  (end_module_procedure_statement
    "end" @keyword.function)
  (end_subroutine_statement
    "end" @keyword.function)
]

[
  (end_if_statement
    "end" @keyword.conditional)
  (end_select_statement
    "end" @keyword.conditional)
  (end_where_statement
    "end" @keyword.conditional)
]

[
  (end_do_label_loop_statement
    "end" @keyword.repeat)
  (end_do_loop_statement
    "end" @keyword.repeat)
  (end_forall_statement
    "end" @keyword.repeat)
]

; Parameters
(keyword_argument
  name: (identifier) @variable.parameter)

(parameters
  (identifier) @variable.parameter)

; Properties
(derived_type_member_expression
  (type_member) @variable.member)

(subroutine_call
  (derived_type_member_expression
    (type_member) @function.method.call))

; Enumerators
(enumerator_statement
  [
    (identifier) @constant
    (init_declarator
      .
      (identifier) @constant)
  ])

; Operators
[
  "+"
  "-"
  "*"
  "**"
  "/"
  "="
  "<"
  ">"
  "<="
  ">="
  "=="
  "/="
  "//"
  (assumed_rank)
] @operator

[
  ".and."
  ".or."
  ".eqv."
  ".neqv."
  ".lt."
  ".gt."
  ".le."
  ".ge."
  ".eq."
  ".ne."
  ".not."
] @keyword.operator

; Punctuation
[
  "["
  "]"
] @punctuation.bracket

[
  "("
  ")"
] @punctuation.bracket

[
  "<<<"
  ">>>"
] @punctuation.bracket

(array_literal
  [
    "(/"
    "/)"
  ] @punctuation.bracket)

[
  ":"
  ","
  "%"
  "::"
  "=>"
] @punctuation.delimiter

[
  (bind_statement
    "/" @punctuation.delimiter)
  (data_value
    "/" @punctuation.delimiter)
  (edit_descriptor
    "/" @punctuation.delimiter)
  (save_statement
    "/" @punctuation.delimiter)
  (transfer_items
    "/" @punctuation.delimiter)
  (variable_group
    "/" @punctuation.delimiter)
]

; pointer assignment and initialization
[
  (pointer_association_statement
    "=>" @operator)
  (pointer_init_declarator
    "=>" @operator)
]

; Literals
(string_literal) @string

(number_literal) @number

(boolean_literal) @boolean

(null_literal) @constant.builtin

; Comments
(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^!>"))
