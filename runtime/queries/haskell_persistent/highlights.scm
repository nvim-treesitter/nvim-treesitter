; ----------------------------------------------------------------------------
; Literals and comments
(integer) @number

(float) @number.float

(char) @character

(string) @string

(attribute_name) @attribute

(attribute_exclamation_mark) @attribute

(comment) @comment @spell

; ----------------------------------------------------------------------------
; Keywords, operators, includes
[
  "Id"
  "Primary"
  "Foreign"
  "deriving"
  "References"
] @keyword

"=" @operator

; ----------------------------------------------------------------------------
; Functions and variables
(variable) @variable.member ; field names

; ----------------------------------------------------------------------------
; Types
[
  (type)
  (con_unit) ; unit, as in ()
] @type

(constructor) @constructor
