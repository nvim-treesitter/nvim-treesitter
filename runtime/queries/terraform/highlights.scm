; inherits: hcl

; Terraform specific references
;
;
; local/module/data/var/output/count/each/self
(expression
  (variable_expr
    (identifier) @variable.builtin
    (#any-of? @variable.builtin "data" "var" "local" "module" "output" "count" "each" "self"))
  (get_attr
    (identifier) @variable.member))

; path.root/cwd/module
(expression
  (variable_expr
    (identifier) @variable.builtin @_object
    (#eq? @_object "path"))
  (get_attr
    (identifier) @variable.builtin @_attribute
    (#any-of? @_attribute "root" "cwd" "module")))

; terraform.workspace
(expression
  (variable_expr
    (identifier) @variable.builtin @_object
    (#eq? @_object "terraform"))
  (get_attr
    (identifier) @variable.builtin @_attribute
    (#eq? @_attribute "workspace")))

; Terraform specific keywords
; FIXME: ideally only for identifiers under a `variable` block to minimize false positives
([
  (expression
    .
    (variable_expr
      (identifier) @type.builtin) .)
  (function_call
    (identifier) @type.builtin)
]
  (#any-of? @type.builtin "bool" "string" "number" "object" "tuple" "list" "map" "set" "any"))

; These are also expressions
(object_elem
  key: (expression
    (variable_expr
      (identifier) @property)))
