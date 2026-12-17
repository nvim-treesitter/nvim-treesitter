[
  (annotation_targets)
  (const)
  (const_list)
  (enum)
  (field)
  (generics)
  (group)
  (implicit_generics)
  (interface)
  (method)
  (method_parameters)
  (named_return_types)
  (struct)
  (struct_shorthand)
  (union)
] @indent

[
  ")"
  "}"
] @outdent

(struct_shorthand
  .
  "("
  .
  (property) @anchor) @align

(const_list
  .
  "["
  .
  (const_value) @anchor) @align

(concatenated_string
  .
  (_) @anchor) @align

; (lines in broken code keep their indent)
[
  (comment)
  (ERROR)
] @opaque
