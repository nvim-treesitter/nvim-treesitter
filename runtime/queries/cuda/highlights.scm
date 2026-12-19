; inherits: cpp

[
  "<<<"
  ">>>"
] @punctuation.bracket

[
  "__host__"
  "__device__"
  "__tile__"
  "__global__"
  "__tile_global__"
  "__managed__"
  "__forceinline__"
  "__noinline__"
] @keyword.modifier

"__launch_bounds__" @keyword.modifier

; C++ modules and reflection (not supported by the cpp grammar yet)
[
  "export"
  "import"
] @keyword.import

"module" @keyword.type

(module_name
  (identifier) @module)

"^^" @operator

[
  "[:"
  ":]"
] @punctuation.bracket
