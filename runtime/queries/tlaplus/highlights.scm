; Keywords
[
  "ACTION"
  "ASSUME"
  "ASSUMPTION"
  "AXIOM"
  "BY"
  "CHOOSE"
  "CONSTANT"
  "CONSTANTS"
  "COROLLARY"
  "DEF"
  "DEFINE"
  "DEFS"
  "EXCEPT"
  "HAVE"
  "HIDE"
  "IN"
  "LEMMA"
  "LET"
  "NEW"
  "OBVIOUS"
  "OMITTED"
  "PICK"
  "PROOF"
  "PROPOSITION"
  "PROVE"
  "QED"
  "RECURSIVE"
  "STATE"
  "SUFFICES"
  "TAKE"
  "TEMPORAL"
  "THEOREM"
  "USE"
  "VARIABLE"
  "VARIABLES"
  "WITNESS"
  (address)
  (exists)
  (forall)
  (temporal_exists)
  (temporal_forall)
] @keyword

;  Pluscal keywords
[
  (pcal_algorithm_start)
  "algorithm"
  "begin"
  "call"
  "define"
  "end"
  "goto"
  "process"
  (pcal_skip)
  "variable"
  "variables"
  "with"
  (pcal_end_with)
] @keyword

"assert" @keyword.debug

[
  "LAMBDA"
  "macro"
  "procedure"
] @keyword.function

(pcal_macro
  "end" @keyword.function)

(pcal_procedure
  "end" @keyword.function)

[
  "EXTENDS"
  "INSTANCE"
  "WITH"
] @keyword.import

"MODULE" @keyword.type

[
  "LOCAL"
  "ONLY"
  "fair"
] @keyword.modifier

[
  "await"
  "when"
] @keyword.coroutine

(pcal_with
  "=" @operator)

(pcal_process
  "=" @operator)

[
  "CASE"
  "ELSE"
  "IF"
  "OTHER"
  "THEN"
  "if"
  "then"
  "else"
  "elsif"
  (pcal_end_if)
  "either"
  "or"
  (pcal_end_either)
] @keyword.conditional

(case_proof_step
  "CASE" @keyword)

[
  "while"
  "do"
  (pcal_end_while)
] @keyword.repeat

(pcal_with
  "do" @keyword)

(pcal_return) @keyword.return

"print" @function.macro

; Literals
(binary_number
  (format) @number)

(binary_number
  (value) @number)

(boolean) @boolean

(boolean_set) @type.builtin

(hex_number
  (format) @number)

(hex_number
  (value) @number)

(int_number_set) @type.builtin

(nat_number) @number

(nat_number_set) @type.builtin

(octal_number
  (format) @number)

(octal_number
  (value) @number)

(real_number) @number.float

(real_number_set) @type.builtin

(string) @string

(escape_char) @string.escape

(string_set) @type.builtin

; Namespaces
(extends
  (identifier_ref) @module)

(instance
  (identifier_ref) @module)

(module
  name: (identifier) @module)

(pcal_algorithm
  name: (identifier) @module)

; Operators, functions, and macros
(bound_infix_op
  symbol: (_) @operator)

(bound_nonfix_op
  symbol: (_) @operator)

(bound_postfix_op
  symbol: (_) @operator)

(bound_prefix_op
  symbol: (_) @operator)

(prefix_op_symbol) @operator

(infix_op_symbol) @operator

(postfix_op_symbol) @operator

[
  (assign)
  (def_eq)
  (gets)
  (set_in)
] @operator

[
  "SF_"
  "WF_"
  (domain)
  (enabled)
  (powerset)
  (unchanged)
  (union)
] @keyword.operator

(function_definition
  name: (identifier) @function)

(module_definition
  name: (_) @module)

(operator_definition
  name: (_) @function.macro)

(pcal_macro_decl
  name: (identifier) @function.macro)

(pcal_macro_call
  name: (identifier) @function.macro)

(pcal_proc_decl
  name: (identifier) @function)

(pcal_process
  name: (identifier) @function)

(recursive_declaration
  (identifier) @function.macro)

(recursive_declaration
  (operator_declaration
    name: (_) @function.macro))

; Constants and variables
(constant_declaration
  (identifier) @constant)

(constant_declaration
  (operator_declaration
    name: (_) @constant))

(pcal_var_decl
  (identifier) @variable)

(pcal_with
  (identifier) @variable.parameter)

("."
  .
  (identifier) @variable.member)

(record_literal
  (identifier) @variable.member)

(set_of_records
  (identifier) @variable.member)

(variable_declaration
  (identifier) @variable)

; Parameters
(choose
  (identifier) @variable.parameter)

(choose
  (tuple_of_identifiers
    (identifier) @variable.parameter))

(lambda
  (identifier) @variable.parameter)

(module_definition
  (operator_declaration
    name: (_) @variable.parameter))

(module_definition
  parameter: (identifier) @variable.parameter)

(operator_definition
  (operator_declaration
    name: (_) @variable.parameter))

(operator_definition
  parameter: (identifier) @variable.parameter)

(pcal_macro_decl
  parameter: (identifier) @variable.parameter)

(pcal_proc_var_decl
  (identifier) @variable.parameter)

(quantifier_bound
  (identifier) @variable.parameter)

(quantifier_bound
  (tuple_of_identifiers
    (identifier) @variable.parameter))

(unbounded_quantification
  (identifier) @variable.parameter)

; Delimiters
[
  (langle_bracket)
  (rangle_bracket)
  (rangle_bracket_sub)
  "{"
  "}"
  "["
  "]"
  "]_"
  "("
  ")"
] @punctuation.bracket

[
  ","
  ":"
  "."
  "!"
  ";"
  (bullet_conj)
  (bullet_disj)
  (placeholder)
  (all_map_to)
  (case_arrow)
  (case_box)
  (label_as)
  (maps_to)
] @punctuation.delimiter

(prev_func_val) @variable.builtin

; Proofs
(assume_prove
  (new
    (identifier) @variable.parameter))

(assume_prove
  (new
    (operator_declaration
      name: (_) @variable.parameter)))

(assumption
  name: (identifier) @constant)

(pick_proof_step
  (identifier) @variable.parameter)

(proof_step_id
  "<" @punctuation.bracket)

(proof_step_id
  (level) @label)

(proof_step_id
  (name) @label)

(proof_step_id
  ">" @punctuation.bracket)

(proof_step_ref
  "<" @punctuation.bracket)

(proof_step_ref
  (level) @label)

(proof_step_ref
  (name) @label)

(proof_step_ref
  ">" @punctuation.bracket)

(take_proof_step
  (identifier) @variable.parameter)

(theorem
  name: (identifier) @constant)

; Comments and tags
(block_comment
  "(*" @comment)

(block_comment
  "*)" @comment)

(block_comment_text) @comment @spell

(comment) @comment @spell

(single_line) @comment

(_
  label: (identifier) @label)

(label
  name: (_) @label)

(pcal_goto
  statement: (identifier) @label)
