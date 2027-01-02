[
  "%parameter"
  "%token"
  "%type"
  "%start"
  "%attribute"
  "%left"
  "%right"
  "%nonassoc"
  "%prec"
  "%merge"
] @keyword

[
  "%public"
  "%inline"
] @keyword.modifier

"%on_error_reduce" @keyword.exception

"let" @keyword.function

[
  ":"
  "|"
  ";"
  ","
] @punctuation.delimiter

[
  (equality_symbol)
  "="
  "~"
] @operator

(modifier) @operator

"_" @character.special

[
  "<"
  ">"
  "{"
  "}"
  "%{"
  "%}"
  "%%"
] @punctuation.special

[
  "("
  ")"
] @punctuation.bracket

(old_rule
  (symbol) @variable.parameter)

(old_rule
  .
  (flags)?
  .
  (symbol) @function)

(new_rule
  (lid) @function)

(new_rule
  (symbol) @variable.parameter)

(precedence
  (symbol) @variable.parameter)

(funcall) @function.call

; Not very accurant but does a decent job
(uid) @constant

(ocaml_type) @type

[
  (comment)
  (line_comment)
  (ocaml_comment)
] @comment @spell
