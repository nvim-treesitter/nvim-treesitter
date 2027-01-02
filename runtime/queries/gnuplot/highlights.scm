; highlights.scm
(comment) @comment @spell

; built-in named values (palette presets, special colour names).
; `bgnd` and `background` are gnuplot synonyms for the same colour; both are
; separate literals in the grammar, so both need naming here.
[
  "viridis"
  "black"
  "bgnd"
  "background"
  ; colour or size taken from the data (`lc variable`)
  "variable"
] @constant.builtin

(identifier) @variable

[
  "["
  "]"
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(operator) @operator

[
  "="
  ; datablock heredoc (`$data << EOD`) and the left-shift operator share one
  ; token, so this capture covers both roles
  "<<"
] @operator

[
  ","
  ":"
] @punctuation.delimiter

; open range end — `set xrange [*:*]`, `array A[*]`: a wildcard, not a product
"*" @character.special

(keyword_op) @keyword.operator

(ternary_op) @keyword.conditional.ternary

[
  "for"
  "in"
  "do"
  "while"
] @keyword.repeat

; -----------------------------------------------------------------------
; Commands
"cmd" @keyword

("cmd" @keyword.repeat
  (#any-of? @keyword.repeat "break" "continue"))

("cmd" @keyword.import
  (#any-of? @keyword.import "load" "call" "import"))

(cmd_import
  "kw_fn" @keyword.import)

; pseudo plot-elements: they fill an element slot but name no data source
[
  "newhistogram"
  "newspiderplot"
  "keyentry"
] @keyword

; connector words. `kw_fn` is the alias tier (at/via/from/to/by); `inverse`
; (set link) and `sample` (plot sample) read the same way in their clause.
[
  "inverse"
  "sample"
  "kw_fn"
] @keyword

"kw_cond" @keyword.conditional

[
  "front"
  "back"
  "depthorder"
  "clip"
  "zclip"
  "filled"
  "nofilled"
  ; coordinate systems (first/second/graph/screen/character/polar) — alias "coord"
  "coord"
  ; on/off toggle flags ({no}X) — alias "flag"
  "flag"
] @keyword.modifier

; enumerated VALUES / modes (alias "mod")
"mod" @constant.builtin

; binary rotate= angle-unit suffixes (rotate=90deg / rotate=0.5 pi);
; the attached form 0.5pi folds into the number token instead
[
  "degrees"
  "pi"
] @constant.builtin

; plot/splot ELEMENT clauses (alias "attr")
; (title/notitle/with/using/index/every/axes/smooth in a plot command;
;  distinct from set-option names which are @property)
"attr" @keyword

; Keys like `dx=1`
(binary_options
  "attr" @property)

; -----------------------------------------------------------------------
; Names of options and settings
[
  ; Terminal output path
  "name"
  ; Style attribute shorthands (K constants + datafile keywords)
  "sa"
  "dt"
  "fc"
  "fs"
  "lc"
  "lt"
  "ps"
  "pt"
  "tc"
  "skip"
  "expand"
  "title"
  ; set/show/unset option heads (alias "opt"), option-body suboption
  ; keywords (alias "arg"), and set style options (alias "st_opt") —
  ; distinct clause families, same visual group
  "opt"
  "arg"
  "st_opt"
  "size"
  "separator"
  ; plot / datafile misc
  "whiskerbars"
  ; binary datafile modifiers
  "binary"
  "format"
  "filetype"
  "record"
  "array"
  "origin"
  "dx"
  "dy"
  "level"
  "endian"
  "matrix"
  "zsort"
  "mask"
  "sharpen"
  ; command-argument keywords (exit forms, pause mouse)
  ; the `pause` end conditions themselves are `mod` tier
  "message"
  "status"
  "mouse"
  ; fit modifiers
  "errors"
  ; geometry / arrow options
  "angle"
  "length"
  ; offset / scale
  "offset"
  "scale"
  ; contour / palette / axis
  "range"
  "missing"
  "interpolate"
  ; rotation
  "rotate"
  ; pm3d
  "scanorder"
  "position"
  ; fill pattern
  "pattern"
  ; data / fit extras
  "variables"
  "datablocks"
  "commentschars"
  "functions"
  ; colorspec
  "rgbcolor"
  ; palette model / presets / cubehelix options
  "model"
  ; pm3d / lighting
  "corners2color"
  "primary"
  "specular"
  "spec2"
  "rot_x"
  "rot_z"
  ; layout / spacing / multiplot
  "layout"
  "spacing"
  "frac"
  ; watch-label / surface options
  "point"
  ; tics keyword (grid / paxis — covers xtics, ytics, ztics contexts)
  "tics"
  ; paxis label keyword (key("label",3) with default aka="label")
  "label"
  ; ellipses style
  "units"
  ; stats output prefix
  "prefix"
  ; textbox / multiplot margins (anonymous "margins" string)
  "margins"
] @property

; -----------------------------------------------------------------------
; Values of options
[
  ; coordinate systems / axes
  "axes_opts"
  ; coordinate axis-family prefix (the coord systems first/second/graph/screen/
  ; character/polar are aliased to (coord) -> @keyword.modifier above)
  "axis"
  ; smooth subtypes still emitted as own token (value-modes csplines/bezier/… → "mod")
  "closed"
  "between"
  "above"
  "below"
  ; plot styles (`with lines`)
  "plt_st"
  ; plot / datafile misc
  "pixels"
  "beginning"
  "long"
  ; positioning / key
  "base"
  "begin"
  "center"
  "end"
  "cen"
  "lef"
  "rig"
  ; pm3d / 3d options
  "c2c"
  "retrace"
  "Phong"
  ; data separators
  "whitespace"
  "tab"
  "comma"
  ; palette stack
  "push"
  "pop"
  ; endian options (binary)
  "little"
  "big"
  "swap"
  "swab"
  "middle"
  "pdp"
  ; arrow heads
  "head"
  ; border / extend / range modifiers
  "restore"
  ; save changes
  "changes"
  ; set fit
  "default"
  ; set view
  "map"
  ; fill / line style modes
  "empty"
  "solid"
  "transparent"
  ; datafile lc/fc palette shorthand
  "palette"
  ; palette colour models (set palette model)
  "RGB"
  "CMY"
  "HSV"
  ; terminal options
  "monochrome"
  "color"
  "animate"
  "input"
  (hull)
  "units_opt"
] @constant.builtin

; binary filetype= value (png/jpg/gif/bin parsed as identifier in field)
(binary_options
  filetype: (identifier) @constant.builtin)

; -----------------------------------------------------------------------
; Words that switch something on or off
[
  ; flip binary axes
  "flipx"
  "flipy"
  "flipz"
  ; matrix / binary datafile modifiers
  "columnheaders"
  "rowheaders"
  "nonuniform"
  "sparse"
  "transpose"
  "volatile"
  "noautoscale"
  ; fit modifiers
  "unitweights"
  ; history command options
  "append"
  "quiet"
  "numbers"
  "trim"
  "full"
  ; pm3d / 3d options
  "clip1in"
  "clip4in"
  "nobackground"
] @keyword.modifier

; -----------------------------------------------------------------------
; Macro / datablock identifiers
(macro) @function.macro

(datablock) @variable

[
  (datablock_start)
  (datablock_end)
] @label

; -----------------------------------------------------------------------
; Functions
(function
  name: (identifier) @function.call)

(def_func
  .
  (function
    name: (identifier) @function))

((function
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin
    ; real / complex math
    "abs" "acos" "acosh" "airy" "arg" "asin" "asinh" "atan" "atan2" "atanh" "besj0" "besj1" "besjn"
    "besy0" "besy1" "besyn" "besi0" "besi1" "besin" "cbrt" "ceil" "conj" "cos" "cosh" "exp" "floor"
    "imag" "int" "log" "log10" "norm" "rand" "real" "round" "sgn" "sin" "sinh" "sqrt" "tan" "tanh"
    ; special functions
    "EllipticK" "EllipticE" "EllipticPi" "erf" "erfc" "expint" "gamma" "ibeta" "igamma" "inverf"
    "invibeta" "invigamma" "invnorm" "LambertW" "lgamma" "lnGamma" "SynchrotronF" "uigamma" "voigt"
    "zeta"
    ; libcerf
    "cerf" "cdawson" "faddeeva" "erfi" "FresnelC" "FresnelS" "VP" "VP_fwhm"
    ; libamos — complex Airy / Bessel
    "Ai" "Bi" "BesselH1" "BesselH2" "BesselJ" "BesselY" "BesselI" "BesselK"
    ; strings
    "gprintf" "sprintf" "strlen" "strstrt" "substr" "split" "join" "trim" "word" "words" "system"
    ; arrays
    "index"
    ; time
    "time" "timecolumn" "strftime" "strptime" "tm_hour" "tm_mday" "tm_min" "tm_mon" "tm_sec"
    "tm_wday" "tm_week" "tm_yday" "tm_year" "weekdate_iso" "weekdate_cdc"
    ; using-specifier / plotting
    "column" "columnhead" "stringcolumn" "strcol" "exists" "valid" "value" "hsv2rgb" "palette"
    "rgbcolor" "voxel"))

; bare `title columnheader` (the called form `columnheader(N)` is a (function)
; and matches the builtin list above)
(columnheader) @function.builtin

; -----------------------------------------------------------------------
; Built-in constants
((identifier) @constant.builtin
  (#any-of? @constant.builtin "pi" "NaN" "Inf"))

; -----------------------------------------------------------------------
; Built-in variables (stats output, GPVAL_*, ARG*, vfill loop vars)
; NOTE: The stats variables use #match? because Lua patterns cannot express their
; alternatives and optional suffixes without one pattern per statistic.
((identifier) @variable.builtin
  (#match? @variable.builtin "^\\w+_(mean|stddev|skewness|kurtosis)(_err)?(_x|_y)?$"))

; stats: distribution summaries (+_x/_y)
((identifier) @variable.builtin
  (#match? @variable.builtin "^\\w+_(min|max|sdd|adev|median|sum(sq)?|(lo|up)_quartile)(_x|_y)?$"))

; stats: regression, extents, counts, column metadata
((identifier) @variable.builtin
  (#match? @variable.builtin
    "^\\w+_((slope|intercept)(_err)?|size(_x|_y)|column(s|_header)|records|headers|outofrange|invalid|blank|blocks|correlation|sumxy)$"))

; GPVAL_* / MOUSE_* / FIT_* / ARG*
((identifier) @variable.builtin
  (#lua-match? @variable.builtin "^GPVAL_[%w_]+$"))

; GPVAL_* / MOUSE_* / FIT_* / ARG*
((identifier) @variable.builtin
  (#lua-match? @variable.builtin "^MOUSE_[%w_]+$"))

; GPVAL_* / MOUSE_* / FIT_* / ARG*
((identifier) @variable.builtin
  (#lua-match? @variable.builtin "^FIT_[%w_]+$"))

; GPVAL_* / MOUSE_* / FIT_* / ARG*
((identifier) @variable.builtin
  (#lua-match? @variable.builtin "^ARG[%w_]+$"))

; fixed-name built-ins — plain string comparison, never reaches a regex engine
((identifier) @variable.builtin
  (#any-of? @variable.builtin "GNUTERM" "VoxelDistance" "GridDistance"))

; -----------------------------------------------------------------------
; Array definitions
(def_array
  "array" @keyword)

; -----------------------------------------------------------------------
; Literals
"NaN" @constant.builtin

(number) @number

(string_literal) @string

(escape_sequence) @string.escape

(format_specifier) @string.special

[
  (shell_command)
  (command_substitution)
] @string.special

; watchpoint target (`watch y=50`): the axis/expression name being watched
(plot_element
  target: (identifier) @variable.member)
