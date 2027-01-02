(element) @indent

; the lines of a declaration are aligned with its first line
[
  (Attribute)
  (AttlistDecl)
  (contentspec)
] @align @anchor

(ETag) @outdent

[
  (Comment)
  (doctypedecl)
  (ERROR)
] @opaque

; Several elements with CSS or JavaScript are injected as one, which includes the tags between them
[
  (ETag)
  (EmptyElemTag)
  (STag)
] @indent.no-injection
