; inherits: c

[
  "in"
  "out"
  "inout"
  "uniform"
  "shared"
  "layout"
  "attribute"
  "varying"
  "buffer"
  "coherent"
  "readonly"
  "writeonly"
  "highp"
  "mediump"
  "lowp"
  "centroid"
  "sample"
  "patch"
  "smooth"
  "flat"
  "noperspective"
  "invariant"
  "precise"
  "subroutine"
] @keyword.modifier

"precision" @keyword

(extension_storage_class) @keyword.modifier

((identifier) @variable.builtin
  (#lua-match? @variable.builtin "^gl_"))
