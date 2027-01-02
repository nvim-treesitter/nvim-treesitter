; Keywords
[
  (directive)
  (shebang)
  (pragma)
  (version)
] @keyword.directive

(import) @keyword.import

[
  (alias)
  (asm)
  (invariant)
  (mixin)
  (template)
  (unittest)
  (with)
  (vector)
  (parameters_)
  (goto)
] @keyword

[
  (class)
  (enum)
  (interface)
  (module)
  (struct)
  (union)
] @keyword.type

(manifest_constant
  (enum) @keyword)

(foreach_type
  (enum) @keyword)

[
  (delegate)
  (function)
] @keyword.function

[
  (if)
  (else)
  (switch)
  (case)
  (default)
] @keyword.conditional

[
  (do)
  (for)
  (foreach)
  (foreach_reverse)
  (while)
  (continue)
  (break)
] @keyword.repeat

(function_body
  (do) @keyword)

(function_literal
  (do) @keyword)

(return) @keyword.return

[
  (abstract)
  (deprecated)
  (private)
  (protected)
  (public)
  (package)
  (immutable)
  (final)
  (const)
  (override)
  (static)
] @keyword.modifier

[
  (try)
  (catch)
  (finally)
  (throw)
  (nothrow)
] @keyword.exception

[
  (cast)
  (delete)
  (new)
  (traits)
  (in)
  (is)
  (not_in)
  (not_is)
  (typeid)
  (typeof)
] @keyword.operator

[
  (lazy)
  (align)
  (extern)
  (scope)
  (ref)
  (pure)
  (export)
  (shared)
  (synchronized)
  (gshared)
  (out)
  (inout)
] @keyword.modifier

(parameter_attribute
  (return) @keyword.modifier)

(parameter_attribute
  (in) @keyword.modifier)

(parameter_attribute
  (out) @keyword.modifier)

; Contracts
[
  (in_contract_expression
    (in) @keyword)
  (in_statement
    (in) @keyword)
  (out_contract_expression
    (out) @keyword)
  (out_statement
    (out) @keyword)
]

(scope_guard_statement
  (scope) @keyword)

(synchronized_statement
  (synchronized) @keyword)

[
  (debug)
  (assert)
] @keyword.debug

; Operators
[
  "/="
  "/"
  ".."
  "&"
  "&="
  "&&"
  "|"
  "|="
  "||"
  "-"
  "-="
  "--"
  "+"
  "+="
  "++"
  "<"
  "<="
  "<<"
  "<<="
  ">"
  ">="
  ">>="
  ">>>="
  ">>"
  ">>>"
  "!"
  "!="
  "="
  "=="
  "*"
  "*="
  "%"
  "%="
  "^"
  "^="
  "^^"
  "^^="
  "~"
  "~="
] @operator

; Variables
(identifier) @variable

[
  (this)
  (super)
  (dollar)
] @variable.builtin

; Modules
(module_fqn
  (identifier) @module)

; Attributes
(at_attribute
  [
    "@"
    (identifier)
  ] @attribute)

; Members
(aggregate_body
  (variable_declaration
    (declarator
      (identifier) @variable.member)))

(property_expression
  "."
  (identifier) @variable.member)

(type
  "."
  (identifier) @variable.member)

; Types
(class_declaration
  (class)
  .
  (identifier) @type)

(struct_declaration
  (struct)
  .
  (identifier) @type)

(union_declaration
  (union)
  .
  (identifier) @type)

(enum_declaration
  (enum)
  .
  (identifier) @type)

(alias_declaration
  (alias)
  .
  (identifier) @type)

((identifier) @type
  (#lua-match? @type "^[A-Z].*"))

; Constants (after the general pattern for capitalized names)
(enum_member
  (identifier) @constant)

(manifest_declarator
  .
  (identifier) @constant)

(type
  .
  (identifier) @type .)

(new_expression
  (type
    (identifier) @type .))

[
  (auto)
  (void)
  (bool)
  (byte)
  (ubyte)
  (char)
  (short)
  (ushort)
  (wchar)
  (dchar)
  (int)
  (uint)
  (long)
  (ulong)
  (real)
  (double)
  (float)
  (cent)
  (ucent)
  (ireal)
  (idouble)
  (ifloat)
  (creal)
  (cfloat)
  (string)
  (dstring)
  (wstring)
] @type.builtin

; Functions
(function_declaration
  (identifier) @function)

(aggregate_body
  (function_declaration
    (identifier) @function.method))

(call_expression
  (identifier) @function.call)

(call_expression
  (type
    (identifier) @function.call .))

(call_expression
  (type
    "."
    .
    (identifier) @function.method.call .))

(call_expression
  (property_expression
    (call_expression)
    (identifier) @function.method.call .))

; Parameters
(parameter
  (_)
  (identifier) @variable.parameter)

(function_literal
  "("
  (type
    (identifier) @variable.parameter))

; Constructors
(constructor
  (this) @constructor)

(destructor
  (this) @constructor)

(postblit
  .
  (this) @constructor)

; Punctuation
[
  ";"
  "."
  ":"
  ","
  "=>"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

"..." @punctuation.special

; Ternaries
(ternary_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

; Labels
(label
  (identifier) @label)

(goto_statement
  (identifier) @label)

; Literals
(string_literal) @string

(int_literal) @number

(float_literal) @number.float

(char_literal) @character

[
  (true)
  (false)
] @boolean

[
  (null)
  (special_keyword)
  "exit"
  "success"
  "failure"
] @constant.builtin

(linkage_attribute
  [
    "C"
    "++"
    "D"
    "Objective"
    "-"
    "System"
    "Windows"
  ] @constant.builtin)

; Comments
(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^///[^/]"))

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^///$"))

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[+][+][^+].*[+]/$"))

[
  (constructor
    "~" @punctuation.special)
  (destructor
    "~" @punctuation.special)
]
