; Variables
(list
  (symbol) @variable)

(cons
  (symbol) @variable)

(scope
  (symbol) @variable)

(symbind
  (symbol) @variable)

; Constants
((symbol) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

; Functions
(list
  .
  (symbol) @function.call)

; Namespaces
(symbind
  (symbol) @module
  .
  (keyword))

; Includes
((symbol) @keyword.import
  (#any-of? @keyword.import "use" "import" "load"))

; Keywords
((symbol) @keyword
  (#any-of? @keyword "def" "do" "doc" "let"))

; Keyword literals (e.g. `:foo`)
(keyword) @string.special.symbol

; Special Functions
((list
  .
  (symbol) @keyword.function
  .
  (symbol) @function
  (symbol)? @variable.parameter)
  (#any-of? @keyword.function "defop" "defn" "fn"))

((cons
  .
  (symbol) @keyword.function
  .
  (symbol) @function
  (symbol)? @variable.parameter)
  (#any-of? @keyword.function "defop" "defn" "fn"))

((symbol) @function.builtin
  (#any-of? @function.builtin
    "dump" "mkfs" "json" "log" "error" "now" "cons" "wrap" "unwrap" "eval" "make-scope" "bind"
    "meta" "with-meta" "null?" "ignore?" "boolean?" "number?" "string?" "symbol?" "scope?" "sink?"
    "source?" "list?" "pair?" "applicative?" "operative?" "combiner?" "path?" "empty?" "thunk?" "+"
    "*" "quot" "-" "max" "min" "=" ">" ">=" "<" "<=" "list->source" "across" "emit" "next"
    "reduce-kv" "assoc" "symbol->string" "string->symbol" "str" "substring" "trim" "scope->list"
    "string->fs-path" "string->cmd-path" "string->dir" "subpath" "path-name" "path-stem"
    "with-image" "with-dir" "with-args" "with-cmd" "with-stdin" "with-env" "with-insecure"
    "with-label" "with-port" "with-tls" "with-mount" "thunk-cmd" "thunk-args" "resolve" "start"
    "addr" "wait" "read" "cache-dir" "binds?" "recall-memo" "store-memo" "mask" "list" "list*"
    "first" "rest" "length" "second" "third" "map" "map-pairs" "foldr" "foldl" "append" "filter"
    "conj" "list->scope" "merge" "apply" "id" "always" "vals" "keys" "memo" "succeeds?" "run" "last"
    "take" "take-all" "insecure!" "from" "cd" "wrap-cmd" "mkfile" "path-base" "not"))

((symbol) @function.macro
  (#any-of? @function.macro "current-scope" "quote" "provide" "module" "curryfn" "$" "linux"))

; Conditionals
((symbol) @keyword.conditional
  (#any-of? @keyword.conditional "if" "case" "cond" "when"))

; Repeats
((symbol) @keyword.repeat
  (#eq? @keyword.repeat "each"))

; Operators
((symbol) @operator
  (#any-of? @operator "&" "*" "+" "-" "<" "<=" "=" ">" ">="))

; Punctuation
[
  "("
  ")"
] @punctuation.bracket

[
  "{"
  "}"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

((symbol) @punctuation.delimiter
  (#eq? @punctuation.delimiter "->"))

; Threading macro
(list
  .
  (symbol) @function.macro
  (#eq? @function.macro "->"))

; Literals
(string) @string

(escape_sequence) @string.escape

(path) @string.special.path

(number) @number

(boolean) @boolean

[
  (ignore)
  (null)
] @constant.builtin

"^" @punctuation.special

; Comments
(comment) @comment @spell

; Special forms
((symbol) @keyword.function
  (#eq? @keyword.function "op"))

; (op params scope body)
((list
  .
  (symbol) @_op
  .
  [
    (symbol) @variable.parameter
    (cons
      (symbol) @variable.parameter)
  ])
  (#eq? @_op "op"))

((list
  .
  (symbol) @_op
  .
  (_)
  .
  (symbol) @variable.parameter)
  (#eq? @_op "op"))

((symbol) @keyword.repeat
  (#eq? @keyword.repeat "for"))

((symbol) @keyword.operator
  (#any-of? @keyword.operator "or" "and"))
