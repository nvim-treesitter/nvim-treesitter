(identifier) @variable

(definition
  name: (identifier) @type)

(caveat
  name: (identifier) @function)

(parameter_declaration
  name: (identifier) @variable.parameter)

(generic_type
  base_type: (identifier) @type)

(block
  (relation
    (identifier) @variable.member))

(block
  (permission
    (identifier) @variable.member))

; relations
(rel_expression
  (identifier) @type)

(relation
  (rel_expression
    (hash_literal)
    .
    (identifier) @variable.member))

; permissions
(perm_expression
  (identifier) @variable.member)

(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (selector_expression
    operand: (identifier) @constant
    field: (field_identifier) @function.method.call))

; misc
[
  (plus_literal)
  (minus_literal)
  (amp_literal)
  (pipe_literal)
] @operator

[
  (stabby)
  (hash_literal)
] @punctuation.delimiter

[
  (true)
  (false)
] @boolean

(nil) @constant.builtin

[
  (relation_literal)
  (permission_literal)
] @keyword

(definition_literal) @keyword.type

(caveat_literal) @keyword.function

(comment) @comment @spell
