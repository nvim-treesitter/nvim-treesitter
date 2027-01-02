; inherits: python

; Compound directives
[
  "rule"
  "checkpoint"
] @keyword

"module" @keyword.import

; Top level directives (eg. configfile, include)
(module
  (directive
    name: _ @keyword))

(module
  (directive
    name: "include" @keyword.import))

; Subordinate directives (eg. input, output)
body: (_
  (directive
    name: _ @label))

; rule/module/checkpoint names
(rule_definition
  name: (identifier) @type)

(module_definition
  name: (identifier) @module)

(checkpoint_definition
  name: (identifier) @type)

; Rule imports
(rule_import
  [
    "use"
    "rule"
    "from"
    "exclude"
    "as"
    "with"
  ] @keyword.import)

; Rule inheritance
(rule_inheritance
  "use" @keyword
  "rule" @keyword
  "with" @keyword)

; Wildcard names
(wildcard
  [
    "{"
    "}"
  ] @punctuation.special)

(wildcard
  (identifier) @variable)

(wildcard
  (flag) @variable.parameter.builtin)

; builtin variables
((identifier) @variable.builtin
  (#any-of? @variable.builtin "checkpoints" "config" "gather" "rules" "scatter" "workflow"))

; References to directives in wildcard interpolations
; the #any-of? queries are moved above the #has-ancestor? queries to
; short-circuit the potentially expensive tree traversal, if possible
; see:
; https://github.com/nvim-treesitter/nvim-treesitter/pull/4302#issuecomment-1685789790
; directives in wildcard context
((wildcard
  (identifier) @variable.builtin)
  (#any-of? @variable.builtin
    "input" "jobid" "log" "output" "params" "resources" "rule" "threads" "wildcards"))

((wildcard
  (attribute
    object: (identifier) @variable.builtin))
  (#any-of? @variable.builtin
    "input" "jobid" "log" "output" "params" "resources" "rule" "threads" "wildcards"))

((wildcard
  (subscript
    value: (identifier) @variable.builtin))
  (#any-of? @variable.builtin
    "input" "jobid" "log" "output" "params" "resources" "rule" "threads" "wildcards"))

; directives in block context (eg. within 'run:')
((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "input" "jobid" "log" "output" "params" "resources" "rule" "threads" "wildcards")
  (#has-ancestor? @variable.builtin "directive")
  (#has-ancestor? @variable.builtin "block"))
