(ns test {:clj-kondo/ignore true})
; <- @punctuation.bracket
; ^ @keyword.type
;    ^ @module

 ; asdf
;^^^^^^ @comment

 #_ abc
;^^^^^^ @comment

(func obj)
;^^^^ @function.call
;     ^^^ @variable

 #(+ % %1 %& %a)
;^ @punctuation.special
;  ^ @function.call
;    ^ ^^ ^^ @variable.parameter.builtin
;            ^^ @variable

 abc#
;^^^^ @variable

 &
;^ @punctuation.special

 ->abc
;^^^^^ @constructor

 ->>abc
;^^^^^^ @variable

 *1 *2 *3 *e
;^^ ^^ ^^ ^^ @variable.builtin

 .method
;^^^^^^^ @function.method.call

(.method foo)
;^^^^^^^ @function.method.call

(.-field foo)
;^^^^^^^ @variable.member

 Abc/member
;^^^^^^^^^^ @variable.member

(Abc/method)
;^^^^^^^^^^ @function.method.call

 Abc
;^^^ @type

 abc.
;^^^^ @constructor

 ^abc
;^ @punctuation.special

^java.io.File file
; <- @punctuation.special
;^^^^^^^^^^^^ @type
;             ^^^^ @variable

^java.io.File java.io.File.
; <- @punctuation.special
;^^^^^^^^^^^^ @type
;             ^^^^ @constructor

^java.io.File file.
; <- @punctuation.special
;^^^^^^^^^^^^ @type
;             ^^^^ @constructor

(^java.io.File file)
;^ @punctuation.special
; ^^^^^^^^^^^^ @type
;              ^^^^ @function.call

(^java.io.File .file foo)
;^ @punctuation.special
; ^^^^^^^^^^^^ @type
;              ^^^^ @function.method.call
;                    ^^^@variable

(^java.io.File .-file foo)
;^ @punctuation.special
; ^^^^^^^^^^^^ @type
;              ^^^^ @variable.member
;                     ^^^@variable

(^java.io.File Abc/method foo)
;^ @punctuation.special
; ^^^^^^^^^^^^ @type
;              ^^^^^^^^^^ @function.method.call
;                         ^^^ @variable

 (defn foo [arg1] (+ arg1 1))
;^         ^    ^ ^        ^^ @punctuation.bracket
; ^^^^ @keyword.function
;      ^^^ @function
;           ^^^^     ^^^^ @variable
;                  ^ @operator
;                         ^ @number

 clojure.core/dfn
;^^^^^^^^^^^^^^^^ @variable

 clojure.core/defn
;^^^^^^^^^^^^^^^^ @keyword.function

 any-ns/defn
;^^^^^^^^^^^ @keyword.function

(new Date old new)
;^^^ @keyword.operator
;             ^^^ @variable
