[
  ; CSS and SCSS constructs using { }
  (block)
  ; used by @mixin and @include
  (mixin_block)
  ; maps, lists, arguments
  (map_value)
  (list_value)
  (parameters)
  (arguments)
] @indent

[
  "}"
  ")"
] @outdent

(comment) @opaque

(ERROR
  "{" @indent @extend)
