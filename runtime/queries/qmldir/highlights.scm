; Keywords
(keyword) @keyword

(keyword
  "depends" @keyword.import)

(keyword
  "optional" @keyword.modifier)

; Literals
(number) @number

(float) @number.float

; Variables
[
  (identifier)
  (unit)
] @variable

; Types
((command
  (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

; not a keyword in the grammar
((command
  (identifier) @keyword.import)
  (#eq? @keyword.import "import"))

; Comments
(comment) @comment @spell
