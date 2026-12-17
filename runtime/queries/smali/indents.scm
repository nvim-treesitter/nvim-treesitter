[
  (annotation_directive)
  (array_data_directive)
  (field_definition)
  (list)
  (method_definition)
  (packed_switch_directive)
  (param_directive)
  (parameter_directive)
  (sparse_switch_directive)
  (subannotation_directive)
] @indent

[
  ".end annotation"
  ".end array-data"
  ".end field"
  ".end method"
  ".end packed-switch"
  ".end param"
  ".end parameter"
  ".end sparse-switch"
  ".end subannotation"
  "{"
  "}"
] @outdent

; (lines in broken code keep their indent)
[
  (comment)
  (ERROR)
] @opaque
