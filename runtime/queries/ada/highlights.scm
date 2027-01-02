; highlight queries.
; See the syntax at https://tree-sitter.github.io/tree-sitter/using-parsers#pattern-matching-with-queries
; See also https://github.com/nvim-treesitter/nvim-treesitter/blob/master/CONTRIBUTING.md#parser-configurations
; for a list of recommended @ tags, though not all of them have matching
; highlights in neovim.
[
  "access"
  "all"
  "array"
  "at"
  "begin"
  "declare"
  "delta"
  "digits"
  "do"
  "end"
  "generic"
  "is"
  "mod"
  "new"
  "null"
  "of"
  "others"
  "range"
  "renames"
  "separate"
  "until"
  "with"
  "goto"
] @keyword

[
  "record"
  "interface"
  "subtype"
  "type"
  "body"
  "package"
] @keyword.type

[
  "aliased"
  "constant"
  "abstract"
  "limited"
  "out"
  "overriding"
  "private"
  "protected"
  "synchronized"
  "tagged"
] @keyword.modifier

"use" @keyword.import

"pragma" @keyword.directive

[
  "abort"
  "accept"
  "delay"
  "requeue"
  "task"
  "terminate"
] @keyword.coroutine

[
  "function"
  "procedure"
  "entry"
] @keyword.function

[
  "abs"
  "and"
  "in"
  "not"
  "or"
  "xor"
  "rem"
] @keyword.operator

[
  "exit"
  "while"
  "loop"
  "for"
  "parallel"
  "reverse"
  "some"
] @keyword.repeat

"return" @keyword.return

[
  "case"
  "if"
  "else"
  "then"
  "elsif"
  "select"
  "when"
] @keyword.conditional

[
  "exception"
  "raise"
  "finally"
] @keyword.exception

(comment) @comment @spell

(string_literal) @string

(character_literal) @character

(numeric_literal) @number

(enumeration_type_definition
  (identifier) @constant)

; Highlight the name of subprograms
(procedure_specification
  name: (_) @function)

(function_specification
  name: (_) @function)

(generic_instantiation
  name: (_) @function)

(package_declaration
  name: (_) @module)

(package_body
  name: (_) @module)

(generic_instantiation
  "package"
  .
  name: (_) @module)

(entry_declaration
  .
  (identifier) @function)

; Some keywords should take different categories depending on the context
(multiplying_operator
  "mod" @keyword.operator)

(allocator
  "new" @keyword.operator)

(primary_null
  "null" @constant.builtin)

(protected_type_declaration
  "protected" @keyword.type)

(single_protected_declaration
  "protected" @keyword.type)

(protected_body
  "protected" @keyword.type)

(delay_until_statement
  "until" @keyword.coroutine)

(entry_body
  "end" @keyword.function)

(subprogram_body
  "end" @keyword.function)

(selective_accept
  "or" @keyword.conditional)

(timed_entry_call
  "or" @keyword.conditional)

; `and then`, `or else`
(expression
  [
    "then"
    "else"
  ] @keyword.operator)

; list of interfaces
(derived_type_definition
  "and" @keyword)

(interface_type_definition
  "and" @keyword)

(null_exclusion
  [
    "not"
    "null"
  ] @keyword.modifier)

(overriding_indicator
  "not" @keyword.modifier)

(quantifier
  "all" @keyword.repeat)

(non_empty_mode
  "in" @keyword.modifier)

(general_access_modifier
  "all" @keyword.modifier)

; representation clauses
[
  (at_clause
    [
      "for"
      "use"
    ] @keyword)
  (attribute_definition_clause
    [
      "for"
      "use"
    ] @keyword)
  (enumeration_representation_clause
    [
      "for"
      "use"
    ] @keyword)
  (record_representation_clause
    [
      "for"
      "use"
    ] @keyword)
]

(with_clause
  "with" @keyword.import)

(use_clause
  "use" @keyword.import
  "type" @keyword.import)

(use_clause
  "all" @keyword.import)

(with_clause
  "private" @keyword.import)

(with_clause
  "limited" @keyword.import)

(use_clause
  (_) @module)

(with_clause
  (_) @module)

(loop_statement
  "end" @keyword.repeat)

(if_statement
  "end" @keyword.conditional)

(loop_parameter_specification
  "in" @keyword.repeat)

(iterator_specification
  [
    "in"
    "of"
  ] @keyword.repeat)

(range_attribute_designator
  "range" @attribute.builtin)

(raise_statement
  "with" @keyword.exception)

(gnatprep_declarative_if_statement
  [
    "#if"
    "#elsif"
    "#else"
    "#end"
    "then"
    "if"
  ] @keyword.directive)

(gnatprep_if_statement
  [
    "#if"
    "#elsif"
    "#else"
    "#end"
    "then"
    "if"
  ] @keyword.directive)

(gnatprep_identifier) @constant.macro

(subprogram_declaration
  "is" @keyword.function)

(full_type_declaration
  "is" @keyword.type)

(subtype_declaration
  "is" @keyword.type)

(record_definition
  "end" @keyword.type)

(full_type_declaration
  (_
    "access" @keyword.type))

(array_type_definition
  "array" @keyword.type
  "of" @keyword.type)

(access_to_object_definition
  "access" @keyword.type)

(range_constraint
  "range" @keyword.type)

(signed_integer_type_definition
  "range" @keyword.type)

(index_subtype_definition
  "range" @keyword.type)

(record_type_definition
  (record_definition
    "null" @keyword.type))

(private_type_declaration
  "is" @keyword.type)

(task_type_declaration
  "task" @keyword.type
  "is" @keyword.type)

(subprogram_declaration
  (aspect_specification) @attribute)

; Highlight full subprogram specifications
;(subprogram_body
;    [
;       (procedure_specification)
;       (function_specification)
;    ] @function.spec
;)
((comment) @comment.documentation
  .
  [
    (entry_declaration)
    (subprogram_declaration)
    (parameter_specification)
  ])

(compilation_unit
  .
  (comment) @comment.documentation)

(component_list
  (component_declaration)
  .
  (comment) @comment.documentation)

(enumeration_type_definition
  (identifier)
  .
  (comment) @comment.documentation)
