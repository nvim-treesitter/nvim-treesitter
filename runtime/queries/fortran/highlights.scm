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

(import_statement
  ","
  [
    "all"
    "none"
  ] @keyword)

; Attributes
[
  (none)
  "implicit"
  "intent"
] @attribute

(implicit_statement
  "type" @attribute)

; Keywords
[
  "attributes"
  "associate"
  "block"
  "classis"
  "contains"
  "default"
  "dimension"
  "endassociate"
  "endselect"
  "enumerator"
  "equivalence"
  "extends"
  "goto"
  "intrinsic"
  "non_intrinsic"
  "namelist"
  "parameter"
  "quiet"
  "rank"
  "save"
  "selectcase"
  "selectrank"
  "selecttype"
  "sequence"
  "stop"
  "target"
  "typeis"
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
] @keyword.type

(default) @keyword

; Types
(type_name) @type

(intrinsic_type) @type.builtin

; Qualifiers
[
  "abstract"
  "allocatable"
  "automatic"
  "constant"
  "contiguous"
  "data"
  "deferred"
  "device"
  "external"
  "family"
  "final"
  "generic"
  "global"
  "grid_global"
  "host"
  "initial"
  "local"
  "local_init"
  "managed"
  "nopass"
  "non_overridable"
  "optional"
  "pass"
  "pinned"
  "pointer"
  "private"
  "property"
  "protected"
  "public"
  "shared"
  "static"
  "texture"
  "value"
  "volatile"
  (procedure_qualifier)
] @keyword.modifier

[
  "common"
  "in"
  "inout"
  "out"
] @keyword.modifier

; Labels
[
  (statement_label)
  (statement_label_reference)
] @label

[
  "call"
  "endfunction"
  "endprogram"
  "endprocedure"
  "endsubroutine"
  "function"
  "procedure"
  "program"
  "subroutine"
] @keyword.function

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

(subroutine_call
  (identifier) @function.call)

[
  "character"
  "close"
  "bind"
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
  "else"
  "elseif"
  "elsewhere"
  "endif"
  "endwhere"
  "if"
  "then"
  "where"
] @keyword.conditional

; Repeats
[
  "do"
  "concurrent"
  "enddo"
  "endforall"
  "forall"
  "while"
  "continue"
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
  (end_select_statement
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
  (end_type_statement
    "end" @keyword.type)
]

[
  (end_function_statement
    "end" @keyword.function)
  (end_module_procedure_statement
    "end" @keyword.function)
  (end_program_statement
    "end" @keyword.function)
  (end_subroutine_statement
    "end" @keyword.function)
]

[
  (end_if_statement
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

; Variables
(identifier) @variable

; Parameters
(keyword_argument
  name: (identifier) @variable.parameter)

(parameters
  (identifier) @variable.parameter)

; Properties
(derived_type_member_expression
  (type_member) @variable.member)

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
  "/"
  "%"
  "::"
  "=>"
] @punctuation.delimiter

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
