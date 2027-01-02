(import (rnrs))
;^^^^^^ @keyword.import
; <- @punctuation.bracket

(define limit 10)
;^^^^^^ @keyword
;       ^^^^^ @variable
;             ^^ @number

(define (add x y)
;^^^^^^ @keyword
;        ^^^ @function
  (if (> x 1.5)
;  ^^ @keyword.conditional
;      ^ @operator
;          ^^^ @number
      (display "a\n")
;      ^^^^^^^ @function.builtin
;              ^^ @string
;                ^^ @string.escape
      (let ((c #\c)) #t)))
;      ^^^ @keyword
;              ^^^ @character
;                    ^^ @boolean

(add 'sym `(a ,b))
;^^^ @function.call
;    ^ @punctuation.special
;     ^^^ @string.special.symbol
