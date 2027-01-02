[
  "default"
  "pool"
  "rule"
  "build"
] @keyword

[
  "include"
  "subninja"
] @keyword.import

":" @punctuation.delimiter

[
  "="
  "|"
  "||"
  "|@"
] @operator

[
  "$"
  "{"
  "}"
  (split)
] @punctuation.special

;
; Names
; =====
(pool
  name: (identifier) @type)

(rule
  name: (identifier) @function)

(let
  name: (identifier) @variable)

(expansion
  (identifier) @variable)

(build
  rule: (identifier) @function.call)

;
; Paths and Text
; ==============
(path) @string.special.path

(text) @string

;
; Builtins
; ========
(pool
  name: (identifier) @type.builtin
  (#eq? @type.builtin "console"))

(build
  rule: (identifier) @function.builtin
  (#any-of? @function.builtin "phony" "dyndep"))

; Top level bindings
; ------------------
(manifest
  (let
    name: ((identifier) @variable.builtin
      (#any-of? @variable.builtin "builddir" "ninja_required_version"))))

; Rules bindings
; -----------------
(rule
  (body
    (let
      name: (identifier) @constant.builtin
      (#not-any-of? @constant.builtin
        "command" "depfile" "deps" "msvc_deps_prefix" "description" "dyndep" "generator" "in"
        "in_newline" "out" "restat" "rspfile" "rspfile_content" "pool"))))

;
; Expansion
; ---------
(expansion
  (identifier) @variable.builtin
  (#any-of? @variable.builtin "in" "out"))

;
; Escape sequences
; ================
(quote) @string.escape

;
; Others
; ======
(comment) @comment @spell
