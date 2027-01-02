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

; Includes
((symbol) @keyword.import
  (#any-of? @keyword.import "use" "import" "load" "provide"))

; Keywords
((symbol) @keyword
  (#any-of? @keyword "def" "do" "let"))

((symbol) @keyword.type
  (#eq? @keyword.type "module"))

; Keyword literals (e.g. `:foo`)
(keyword) @string.special.symbol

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
  (#any-of? @function.macro "current-scope" "quote" "doc" "curryfn" "$" "linux"))

; Namespaces (`foo:bar`, but not `foo :bar`, which is parsed as the same node)
((symbind
  (symbol) @module
  .
  (keyword)) @_symbind
  (#lua-match? @_symbind "^%S+$"))

((list
  .
  (symbind
    (keyword
      (symbol) @function.call)) @_symbind)
  (#lua-match? @_symbind "^%S+$"))

; Special Functions
((list
  .
  (symbol) @keyword.function
  .
  (symbol) @function)
  (#any-of? @keyword.function "defop" "defn"))

((cons
  .
  (symbol) @keyword.function
  .
  (symbol) @function)
  (#any-of? @keyword.function "defop" "defn"))

; Parameters
((list
  .
  (symbol) @_keyword
  .
  (symbol)
  .
  [
    (symbol) @variable.parameter
    (cons
      (symbol) @variable.parameter)
  ])
  (#any-of? @_keyword "defop" "defn"))

((list
  .
  (symbol) @_keyword
  .
  [
    (symbol) @variable.parameter
    (cons
      (symbol) @variable.parameter)
  ])
  (#any-of? @_keyword "fn" "op"))

; (defop name params scope body)
((list
  .
  (symbol) @_keyword
  .
  (symbol)
  .
  (_)
  .
  (symbol) @variable.parameter)
  (#eq? @_keyword "defop"))

; (op params scope body)
((list
  .
  (symbol) @_keyword
  .
  (_)
  .
  (symbol) @variable.parameter)
  (#eq? @_keyword "op"))

; Conditionals
((symbol) @keyword.conditional
  (#any-of? @keyword.conditional "if" "case" "cond" "when"))

; Repeats
((symbol) @keyword.repeat
  (#eq? @keyword.repeat "each"))

; Operators
((symbol) @operator
  (#any-of? @operator "*" "+" "-" "<" "<=" "=" ">" ">="))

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

; Rest parameters
((symbol) @punctuation.special
  (#eq? @punctuation.special "&"))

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
  (#any-of? @keyword.function "op" "fn"))

((symbol) @keyword.repeat
  (#eq? @keyword.repeat "for"))

((symbol) @keyword.operator
  (#any-of? @keyword.operator "or" "and"))
