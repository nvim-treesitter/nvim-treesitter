; A highlight query can override the highlights queries before it.
; So the order is important.
; We should highlight general rules, then highlight special forms.
(number) @number

(character) @character

(boolean) @boolean

(string) @string

[
  (comment)
  (block_comment)
] @comment @spell

; highlight for datum comment
; copied from ../clojure/highlights.scm
([
  (comment)
  (sexp_comment)
] @comment
  (#set! priority 105))

(directive) @keyword.directive

(escape_sequence) @string.escape

[
  "("
  ")"
  "["
  "]"
  "#u8("
] @punctuation.bracket

(dot) @punctuation.delimiter

[
  (datum_label_id)
  (datum_reference)
] @label

; variables
(symbol) @variable

((symbol) @variable.builtin
  (#eq? @variable.builtin "."))

; Ellipsis in patterns and templates
((symbol) @character.special
  (#eq? @character.special "..."))

; procedure
(list
  .
  (symbol) @function.call)

; `(define (name args) body)`
(list
  .
  (symbol) @_f
  .
  (list
    .
    (symbol) @function)
  (#lua-match? @_f "^define"))

; special forms
(list
  "["
  (symbol)+ @variable
  "]")

(list
  .
  (symbol) @_f
  .
  (list
    (symbol) @variable.parameter)
  (#any-of? @_f "lambda" "λ"))

(list
  .
  (symbol) @_f
  .
  (list
    (list
      (symbol) @variable))
  (#any-of? @_f
    "let" "let*" "let-syntax" "let-values" "let*-values" "letrec" "letrec*" "letrec-syntax"))

; operators
((symbol) @operator
  (#any-of? @operator "+" "-" "*" "/" "=" "<=" ">=" "<" ">"))

; keyword
(keyword) @string.special.symbol

((symbol) @keyword
  (#any-of? @keyword
    "define" "define-values" "begin" "=>" "let" "let*" "let-values" "let*-values" "letrec" "letrec*"
    "parameterize" "set!"))

((symbol) @function.macro
  (#any-of? @function.macro
    "delay" "identifier-syntax" "quasiquote" "quote" "quote-splicing" "syntax-rules" "unquote"
    "unquote-splicing"))

((symbol) @keyword.conditional
  (#any-of? @keyword.conditional "if" "cond" "case" "when" "unless" "else"))

((symbol) @keyword.function
  (#any-of? @keyword.function
    "lambda" "λ" "case-lambda" "define-syntax" "let-syntax" "letrec-syntax"))

((symbol) @keyword.operator
  (#any-of? @keyword.operator "and" "or"))

((symbol) @keyword.repeat
  (#eq? @keyword.repeat "do"))

((symbol) @keyword.debug
  (#eq? @keyword.debug "assert"))

((symbol) @keyword.type
  (#any-of? @keyword.type "define-library" "define-record-type" "library"))

((symbol) @keyword.import
  (#any-of? @keyword.import "import" "export" "except" "only" "prefix" "rename"))

; builtin procedures
; procedures in R5RS and R6RS but not in R6RS-lib
((symbol) @function.builtin
  (#any-of? @function.builtin
    ; eq
    "eqv?" "eq?" "equal?"
    ; number
    "number?" "complex?" "real?" "rational?" "integer?" "exact?" "inexact?" "zero?" "positive?"
    "negative?" "odd?" "even?" "finite?" "infinite?" "nan?" "max" "min" "abs" "quotient" "remainder"
    "modulo" "div" "div0" "mod" "mod0" "div-and-mod" "div0-and-mod0" "gcd" "lcm" "numerator"
    "denominator" "floor" "ceiling" "truncate" "round" "rationalize" "exp" "log" "sin" "cos" "tan"
    "asin" "acos" "atan" "sqrt" "expt" "exact-integer-sqrt" "make-rectangular" "make-polar"
    "real-part" "imag-part" "magnitude" "angle" "real-valued" "rational-valued?" "integer-valued?"
    "exact" "inexact" "exact->inexact" "inexact->exact" "number->string" "string->number"
    ; boolean
    "boolean?" "not" "boolean=?"
    ; pair
    "pair?" "cons" "car" "cdr" "caar" "cadr" "cdar" "cddr" "caaar" "caadr" "cadar" "caddr" "cdaar"
    "cdadr" "cddar" "cdddr" "caaaar" "caaadr" "caadar" "caaddr" "cadaar" "cadadr" "caddar" "cadddr"
    "cdaaar" "cdaadr" "cdadar" "cdaddr" "cddaar" "cddadr" "cdddar" "cddddr" "set-car!" "set-cdr!"
    ; list
    "null?" "list?" "list" "length" "append" "reverse" "list-tail" "list-ref" "map" "for-each"
    "memq" "memv" "member" "assq" "assv" "assoc"
    ; symbol
    "symbol?" "symbol->string" "string->symbol" "symbol=?"
    ; char
    "char?" "char=?" "char<?" "char>?" "char<=?" "char>=?" "char-ci=?" "char-ci<?" "char-ci>?"
    "char-ci<=?" "char-ci>=?" "char-alphabetic?" "char-numeric?" "char-whitespace?"
    "char-upper-case?" "char-lower-case?" "char->integer" "integer->char" "char-upcase"
    "char-downcase"
    ; string
    "string?" "make-string" "string" "string-length" "string-ref" "string-set!" "string=?"
    "string-ci=?" "string<?" "string>?" "string<=?" "string>=?" "string-ci<?" "string-ci>?"
    "string-ci<=?" "string-ci>=?" "substring" "string-append" "string->list" "list->string"
    "string-for-each" "string-copy" "string-fill!" "string-upcase" "string-downcase"
    ; vector
    "vector?" "make-vector" "vector" "vector-length" "vector-ref" "vector-set!" "vector->list"
    "list->vector" "vector-fill!" "vector-map" "vector-for-each"
    ; bytevector
    "bytevector?" "native-endianness" "make-bytevector" "bytevector-length" "bytevector=?"
    "bytevector-fill!" "bytevector-copy!" "bytevector-copy"
    ; error
    "error" "assertion-violation"
    ; control
    "procedure?" "apply" "force" "call-with-current-continuation" "call/cc" "values"
    "call-with-values" "dynamic-wind" "eval" "scheme-report-environment" "null-environment"
    "interaction-environment"
    ; IO
    "call-with-input-file" "call-with-output-file" "input-port?" "output-port?" "current-input-port"
    "current-output-port" "with-input-from-file" "with-output-to-file" "open-input-file"
    "open-output-file" "close-input-port" "close-output-port"
    ; input
    "read" "read-char" "peek-char" "eof-object?" "char-ready?"
    ; output
    "write" "display" "newline" "write-char"
    ; system
    "load" "transcript-on" "transcript-off"))

; quoted symbols
(quote
  "'" @punctuation.special
  (symbol) @string.special.symbol)

(syntax_quote
  "#'" @punctuation.special
  (symbol) @string.special.symbol)

(list
  .
  (symbol) @_f
  .
  (symbol) @string.special.symbol
  (#eq? @_f "quote"))

; library name
(list
  .
  (symbol) @_lib
  .
  [
    (symbol) @module
    (list
      (symbol) @module)
  ]
  (#eq? @_lib "library"))
