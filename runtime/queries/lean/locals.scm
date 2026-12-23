; Scopes
[
  (module)
  (def)
  (theorem)
  (example)
  (instance)
  (axiom)
  (opaque)
  (structure)
  (inductive)
  (local_definition)
  (fun)
  (forall)
  (exists)
  (alternative)
  (by)
  (do)
  (tactic_block)
] @local.scope

; Definitions
([
  (def
    name: (identifier) @local.definition.function)
  (theorem
    name: (identifier) @local.definition.function)
  (opaque
    name: (identifier) @local.definition.function)
  (axiom
    name: (identifier) @local.definition.function)
  (instance
    name: (identifier) @local.definition.function)
  (local_definition
    name: (identifier) @local.definition.function)
]
  (#set! definition.function.scope "parent"))

([
  (structure
    name: (identifier) @local.definition.type)
  (inductive
    name: (identifier) @local.definition.type)
]
  (#set! definition.type.scope "parent"))

(constructor
  name: (identifier) @local.definition.function)

(field
  name: (identifier) @local.definition.field)

(namespace
  name: (identifier) @local.definition.namespace)

(import
  name: (identifier) @local.definition.import)

(let
  name: (identifier) @local.definition.var)

(have
  name: (identifier) @local.definition.var)

[
  (binders
    (identifier) @local.definition.parameter)
  (explicit_binder
    name: (identifier) @local.definition.parameter)
  (implicit_binder
    name: (identifier) @local.definition.parameter)
  (strict_implicit_binder
    name: (identifier) @local.definition.parameter)
  (instance_binder
    name: (identifier) @local.definition.parameter)
  (binders
    (anonymous_constructor
      (identifier) @local.definition.parameter))
  (binders
    (tuple
      (identifier) @local.definition.parameter))
]

; References
(identifier) @local.reference
