(shebang) @keyword.directive

; Includes
"import" @keyword.import

; Keywords
[
  "asm"
  "const"
  "defer"
  "goto"
  "sql"
  "unsafe"
  "lock"
  "rlock"
] @keyword

"assert" @keyword.debug

[
  "enum"
  "union"
  "struct"
  "interface"
  "type"
  "module"
] @keyword.type

[
  "as"
  "in"
  "!in"
  "or"
  "is"
  "!is"
] @keyword.operator

(import_alias
  "as" @keyword.import)

[
  "match"
  "if"
  "else"
  "select"
] @keyword.conditional

[
  "$if"
  "$else"
  "$for"
] @keyword.directive

[
  "for"
  "continue"
  "break"
] @keyword.repeat

(range_clause
  "in" @keyword.repeat)

"fn" @keyword.function

"return" @keyword.return

[
  "__global"
  "shared"
  "static"
] @keyword.modifier

(global_var_declaration
  "__global" @keyword)

[
  "pub"
  "mut"
] @keyword.modifier

[
  "go"
  "spawn"
] @keyword.coroutine

; Variables
(identifier) @variable

; Namespace
(module_clause
  (identifier) @module)

(import_path
  (import_name
    (identifier) @module))

(import_alias
  (import_name
    (identifier) @module))

; Literals
[
  (true)
  (false)
] @boolean

(interpreted_string_literal) @string

; Types
(struct_declaration
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(type_declaration
  name: (identifier) @type)

(type_reference_expression
  (identifier) @type)

; Labels
(label_reference
  (identifier) @label)

(label_definition
  (identifier) @label)

; Fields
(selector_expression
  field: (reference_expression
    (identifier) @variable.member))

(field_name) @variable.member

(struct_field_declaration
  name: (identifier) @variable.member)

; Parameters
(parameter_declaration
  name: (identifier) @variable.parameter)

(receiver
  name: (identifier) @variable.parameter)

; Constants
(compile_time_if_expression
  condition: [
    (reference_expression
      (identifier) @constant)
    (_
      (reference_expression
        (identifier) @constant))
    (_
      (_
        (reference_expression
          (identifier) @constant)))
    (_
      (_
        (_
          (reference_expression
            (identifier) @constant))))
  ])

(enum_fetch
  (reference_expression
    (identifier) @constant))

(enum_field_definition
  (identifier) @constant)

(const_definition
  name: (identifier) @constant)

((identifier) @variable.builtin
  (#eq? @variable.builtin "err"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "macos" "linux" "windows"))

; Attributes
(attribute) @attribute

; Functions
(function_declaration
  name: (identifier) @function)

(function_declaration
  receiver: (receiver)
  name: (identifier) @function.method)

(static_method_declaration
  name: (identifier) @function.method)

(interface_method_definition
  name: (identifier) @function.method)

(call_expression
  name: (selector_expression
    field: (reference_expression
      (identifier) @function.method.call)))

(call_expression
  name: (reference_expression
    (identifier) @function.call))

((call_expression
  name: [
    (reference_expression
      (identifier) @function.builtin)
    (selector_expression
      field: (reference_expression
        (identifier) @function.builtin))
  ])
  (#any-of? @function.builtin
    "eprint" "eprintln" "error" "exit" "panic" "print" "println" "after" "after_char" "all"
    "all_after" "all_after_last" "all_before" "all_before_last" "any" "ascii_str" "before" "bool"
    "byte" "byterune" "bytes" "bytestr" "c_error_number_str" "capitalize" "clear" "clone"
    "clone_to_depth" "close" "code" "compare" "compare_strings" "contains" "contains_any"
    "contains_any_substr" "copy" "count" "cstring_to_vstring" "delete" "delete_last" "delete_many"
    "ends_with" "eprint" "eprintln" "eq_epsilon" "error" "error_with_code" "exit" "f32" "f32_abs"
    "f32_max" "f32_min" "f64" "f64_max" "fields" "filter" "find_between" "first" "flush_stderr"
    "flush_stdout" "free" "gc_check_leaks" "get_str_intp_u32_format" "get_str_intp_u64_format"
    "grow_cap" "grow_len" "hash" "hex" "hex2" "hex_full" "i16" "i64" "i8" "index" "index_after"
    "index_any" "index_byte" "insert" "int" "is_alnum" "is_bin_digit" "is_capital" "is_digit"
    "is_hex_digit" "is_letter" "is_lower" "is_oct_digit" "is_space" "is_title" "is_upper" "isnil"
    "join" "join_lines" "keys" "last" "last_index" "last_index_byte" "length_in_bytes" "limit"
    "malloc" "malloc_noscan" "map" "match_glob" "memdup" "memdup_noscan" "move" "msg" "panic"
    "panic_error_number" "panic_lasterr" "panic_optional_not_set" "parse_int" "parse_uint"
    "pointers" "pop" "prepend" "print" "print_backtrace" "println" "proc_pidpath" "ptr_str"
    "push_many" "realloc_data" "reduce" "repeat" "repeat_to_depth" "replace" "replace_each"
    "replace_once" "reverse" "reverse_in_place" "runes" "sort" "sort_by_len" "sort_ignore_case"
    "sort_with_compare" "split" "split_any" "split_into_lines" "split_nth" "starts_with"
    "starts_with_capital" "str" "str_escaped" "str_intp" "str_intp_g32" "str_intp_g64"
    "str_intp_rune" "str_intp_sq" "str_intp_sub" "strg" "string_from_wide" "string_from_wide2"
    "strip_margin" "strip_margin_custom" "strlong" "strsci" "substr" "substr_ni" "substr_with_check"
    "title" "to_lower" "to_upper" "to_wide" "tos" "tos2" "tos3" "tos4" "tos5" "tos_clone" "trim"
    "trim_left" "trim_pr" "try_pop" "try_push" "utf32_decode_to_buffer" "utf32_to_str"
    "utf32_to_str_no_malloc" "utf8_char_len" "utf8_getchar" "utf8_str_len" "utf8_str_visible_length"
    "utf8_to_utf32" "v_realloc" "vbytes" "vcalloc" "vcalloc_noscan" "vmemcmp" "vmemcpy" "vmemmove"
    "vmemset" "vstring" "vstring_literal" "vstring_literal_with_len" "vstring_with_len" "vstrlen"
    "vstrlen_char" "winapi_lasterr_str"))

; Built-in types
((type_reference_expression
  (identifier) @type.builtin)
  (#any-of? @type.builtin
    "any" "bool" "byte" "char" "f32" "f64" "i8" "i16" "i32" "i64" "i128" "int" "isize" "rune"
    "string" "u8" "u16" "u32" "u64" "u128" "usize" "voidptr"))

; Operators
[
  "++"
  "--"
  "+"
  "-"
  "*"
  "/"
  "%"
  "~"
  "&"
  "|"
  "^"
  "!"
  "&&"
  "||"
  "!="
  "<<"
  ">>"
  "<"
  ">"
  "<="
  ">="
  "+="
  "-="
  "*="
  "/="
  "&="
  "|="
  "^="
  "<<="
  ">>="
  "="
  ":="
  "=="
  "?"
  "<-"
  ".."
] @operator

; Punctuation
[
  "."
  ","
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

[
  "$"
  "..."
] @punctuation.special

; Literals
(int_literal) @number

(float_literal) @number.float

[
  (c_string_literal)
  (raw_string_literal)
  (interpreted_string_literal)
  (string_interpolation)
] @string

(rune_literal) @character

(string_interpolation
  (interpolation_opening) @punctuation.special
  (interpolation_expression)
  (interpolation_closing) @punctuation.special)

(escape_sequence) @string.escape

[
  (true)
  (false)
] @boolean

[
  (nil)
  (none)
] @constant.builtin

; Comments
[
  (line_comment)
  (block_comment)
] @comment @spell

(_
  (line_comment)+ @comment.documentation
  .
  [
    (function_declaration)
    (type_declaration)
    (enum_declaration)
  ])
