; inherits: c

(condition_clause) @indent

; also indented when it starts on its own line
((field_initializer_list) @indent
  (#set! scope "header"))

(access_specifier) @outdent
