[
  (argument_list)
  (array)
  (assignment)
  (begin)
  (block)
  (call)
  (case)
  (class)
  (do_block)
  (for)
  (hash)
  (if)
  (method)
  (module)
  (parenthesized_statements)
  (singleton_class)
  (singleton_method)
  (unless)
  (until)
  (while)
] @indent

[
  "end"
  ")"
  "]"
  "}"
  (else)
  (elsif)
  (ensure)
  (rescue)
  (when)
] @outdent

[
  (comment)
  (heredoc_body)
] @opaque

; unfinished code
(ERROR
  [
    "do"
    "begin"
    "{"
    "("
    "["
    (method_parameters)
  ] @indent @extend)

(ERROR
  [
    "def"
    "class"
    "module"
    "if"
    "unless"
    "while"
    "until"
    "elsif"
    "case"
    "when"
  ]
  .
  (_) @indent @extend)

(ERROR
  "else" @indent @outdent @extend)
