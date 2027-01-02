; inherits: python

[
  (rule_definition)
  (checkpoint_definition)
  (rule_inheritance)
  (module_definition)
  (directive)
] @indent @extend

(rule_import
  "with"
  ":") @indent @extend

; the last parameter (without a following ",") ends the directive
(directive
  (directive_parameters
    (_) @extend.prevent-once .))
