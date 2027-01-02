; Identifiers
(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "process" "effect"))

(parameters
  (identifier) @variable.parameter)

(function_definition
  (arguments
    (identifier) @variable.parameter))

(access
  definition: (identifier) @variable.member)

(global_metadata
  key: (identifier) @property)

(function_metadata
  function_name: (identifier) @function)

; Literals
(documentation) @string.documentation @spell

[
  (string)
  (fstring)
] @string

(_
  filename: (string) @string.special.path)

(int) @number

(real) @number.float

(unary_number
  (int)) @number

(unary_number
  (real)) @number.float

; Types
[
  (single_precision)
  (double_precision)
  (quad_precision)
  (fixed_point_precision)
] @keyword.modifier

; Functions
(function_definition
  name: (identifier) @function)

(definition
  (identifier) @function
  .
  "="
  .
  (lambda))

(function_names) @function

(function_call
  (identifier) @function.call)

(function_call
  (access
    definition: (identifier) @function.call))

[
  "exp"
  "log"
  "log10"
  "sqrt"
  "abs"
  "floor"
  "ceil"
  "rint"
  "round"
  "acos"
  "asin"
  "atan"
  "cos"
  "sin"
  "tan"
  "atan2"
  "int"
  "float"
  "pow"
  "min"
  "max"
  "fmod"
  "remainder"
  "prefix"
  "attach"
  "enable"
  "control"
  "rdtable"
  "rwtable"
  "select2"
  "select3"
  "lowest"
  "highest"
  "assertbounds"
  (par)
  (seq)
  (sum)
  (prod)
  (mem)
  (vslider_type)
  (hslider_type)
  (nentry_type)
  (vbargraph_type)
  (hbargraph_type)
  (vgroup_type)
  (hgroup_type)
  (tgroup_type)
  "button"
  "checkbox"
  "soundfile"
  "inputs"
  "outputs"
  "route"
] @function.builtin

; Types (after the functions with the same names)
(int_type
  "int" @type.builtin)

(float_type
  "float" @type.builtin)

(any_type) @type.builtin

; xor is a @keyword.operator
[
  (add)
  (sub)
  (mult)
  (div)
  (mod)
  (pow)
  (or)
  (and)
  (lshift)
  (rshift)
  (lt)
  (le)
  (gt)
  (ge)
  (eq)
  (neq)
  (delay)
  (one_sample_delay)
  "="
] @operator

(recursive
  "~" @operator)

(sequential
  ":" @operator)

(split
  "<:" @operator)

(merge
  [
    ":>"
    "+>"
  ] @operator)

; Keywords
[
  (par)
  (seq)
  (sum)
  (prod)
] @keyword.repeat

(file_import
  "import" @keyword.import)

(component
  "component" @keyword.import)

(library
  "library" @keyword.import)

"ffunction" @keyword.function

[
  (wire)
  (cut)
  "declare"
  "with"
  "letrec"
  "where"
  "environment"
  "waveform"
  "fconstant"
  "fvariable"
] @keyword

"case" @keyword.conditional

(xor) @keyword.operator

; Punctuation
[
  ","
  ";"
  "."
  "=>"
  "->"
] @punctuation.delimiter

(parallel
  "," @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Comments
(comment) @comment @spell

; Tags
(documentation
  [
    "<mdoc>"
    "</mdoc>"
  ] @tag)

; Tags
[
  "<mdoc>"
  "</mdoc>"
  "<metadata>"
  "</metadata>"
  "<equation>"
  "</equation>"
  "<diagram>"
  "</diagram>"
  "<listing"
  "/>"
  (doc_notice)
] @tag
