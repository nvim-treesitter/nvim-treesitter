(comment) @comment @spell

(command
  name: (simple_word) @function.call)

"proc" @keyword.function

(procedure
  name: (_) @function)

(set
  (id) @variable)

(argument
  name: (_) @variable.parameter)

((simple_word) @variable.builtin
  (#any-of? @variable.builtin
    "argc" "argv" "argv0" "auto_path" "env" "errorCode" "errorInfo" "tcl_interactive" "tcl_library"
    "tcl_nonwordchars" "tcl_patchLevel" "tcl_pkgPath" "tcl_platform" "tcl_precision"
    "tcl_rcFileName" "tcl_traceCompile" "tcl_traceExec" "tcl_wordchars" "tcl_version"))

[
  "expr"
  "regexp"
  "regsub"
] @function.builtin

(command
  name: (simple_word) @function.builtin
  (#any-of? @function.builtin
    "append" "cd" "dict" "eval" "exec" "exit" "incr" "info" "join" "lappend" "lassign" "lindex"
    "linsert" "list" "llength" "lrange" "lrepeat" "lreplace" "lreverse" "lsearch" "lset" "lsort"
    "puts" "split" "subst" "trace" "unset"))

(command
  name: (simple_word) @keyword.return
  (#eq? @keyword.return "return"))

(command
  name: (simple_word) @keyword.exception
  (#any-of? @keyword.exception "error" "throw"))

(command
  name: (simple_word) @keyword.conditional
  (#any-of? @keyword.conditional "default" "switch"))

(command
  name: (simple_word) @keyword.repeat
  (#any-of? @keyword.repeat "break" "continue" "lmap"))

(command
  name: (simple_word) @keyword.import
  (#any-of? @keyword.import "package" "source"))

(command
  name: (simple_word) @keyword
  (#eq? @keyword "variable"))

[
  "global"
  "set"
] @keyword

[
  "catch"
  "error"
  "on"
  "try"
  "finally"
] @keyword.exception

"namespace" @keyword.type

(unpack) @punctuation.special

[
  "while"
  "foreach"
] @keyword.repeat

[
  "if"
  "else"
  "elseif"
  "then"
] @keyword.conditional

[
  "**"
  "/"
  "*"
  "%"
  "+"
  "-"
  "<<"
  ">>"
  ">"
  "<"
  ">="
  "<="
  "=="
  "!="
  "&"
  "^"
  "|"
  "&&"
  "||"
] @operator

[
  "eq"
  "ne"
  "in"
  "ni"
] @keyword.operator

(variable_substitution) @variable

(quoted_word) @string

(escaped_character) @string.escape

[
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

";" @punctuation.delimiter

((simple_word) @number
  (#lua-match? @number "^[0-9]+$"))

((simple_word) @boolean
  (#any-of? @boolean "true" "false"))

; after apply array auto_execok auto_import auto_load auto_mkindex auto_qualify
; auto_reset bgerror binary chan clock close coroutine dde encoding eof fblocked
; fconfigure fcopy file fileevent filename flush format gets glob history http
; interp load mathfunc mathop memory msgcat my next nextto open parray pid
; pkg::create pkg_mkIndex platform platform::shell pwd re_syntax read refchan
; registry rename safe scan seek self socket source string tailcall tcl::prefix
; tcl_endOfWord tcl_findLibrary tcl_startOfNextWord tcl_startOfPreviousWord
; tcl_wordBreakAfter tcl_wordBreakBefore tcltest tell time timerate tm
; transchan unknown unload update uplevel upvar vwait yield yieldto zlib
