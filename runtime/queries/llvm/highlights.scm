[
  (local_var)
  (global_var)
] @variable

(type) @type

(type_keyword) @type.builtin

(type
  [
    (local_var)
    (global_var)
  ] @type)

(global_type
  (local_var) @type.definition)

(function_header
  (argument_list
    (argument
      (value
        (var
          (local_var) @variable.parameter)))))

(_
  inst_name: _ @keyword.operator)

[
  "catch"
  "filter"
] @keyword.exception

[
  "to"
  "unwind"
  "from"
  "cleanup"
] @keyword

[
  "nuw"
  "nsw"
  "exact"
  "swifterror"
  "volatile"
  "inbounds"
  "inrange"
  (fast_math)
] @keyword.modifier

(icmp_cond) @keyword

(fcmp_cond) @keyword

(instruction_call
  callee: (value
    (var
      [
        (global_var)
        (local_var)
      ] @function.call)))

(instruction_invoke
  callee: (value
    (var
      [
        (global_var)
        (local_var)
      ] @function.call)))

(instruction_callbr
  callee: (value
    (var
      [
        (global_var)
        (local_var)
      ] @function.call)))

(function_header
  name: _ @function)

[
  "declare"
  "define"
] @keyword.function

[
  "target"
  "triple"
  "datalayout"
  "source_filename"
  "addrspace"
  "blockaddress"
  "align"
  "syncscope"
  "within"
  "uselistorder"
  "uselistorder_bb"
  "module"
  "asm"
  "unwind"
  "global"
  "constant"
  "alias"
  "ifunc"
  "section"
  "comdat"
  "any"
  "exactmatch"
  "largest"
  "nodeduplicate"
  "samesize"
  "attributes"
  "vscale"
] @keyword

"type" @keyword.type

[
  "no_cfi"
  (dso_local)
  (linkage_aux)
  (visibility)
  (calling_conv)
  "sideeffect"
  "alignstack"
  "inteldialect"
  "externally_initialized"
  "distinct"
] @keyword.modifier

[
  "thread_local"
  "localdynamic"
  "initialexec"
  "localexec"
  (unnamed_addr)
  (dll_storage_class)
] @keyword.modifier

(attribute_name) @attribute

(number) @number

(comment) @comment @spell

(string) @string

(cstring) @string

(label) @label

(_
  inst_name: "ret" @keyword.return)

(float) @number.float

[
  (struct_value)
  (array_value)
  (vector_value)
] @constructor

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "<"
  ">"
  "<{"
  "}>"
] @punctuation.bracket

[
  ","
  ":"
] @punctuation.delimiter

[
  "="
  "|"
  "x"
] @operator

"..." @punctuation.special

[
  "true"
  "false"
] @boolean

[
  "undef"
  "poison"
  "null"
  "none"
  "zeroinitializer"
] @constant.builtin
