; General
(label
  [
    (ident)
    (word)
  ] @label)

; The grammar parses every operand that is a word as a register, including symbols and jump targets.
(reg) @variable

((reg) @variable.builtin
  (#any-of? @variable.builtin
    "al" "ah" "ax" "eax" "rax" "bl" "bh" "bx" "ebx" "rbx" "cl" "ch" "cx" "ecx" "rcx" "dl" "dh" "dx"
    "edx" "rdx" "sil" "si" "esi" "rsi" "dil" "di" "edi" "rdi" "spl" "sp" "esp" "rsp" "bpl" "bp"
    "ebp" "rbp" "ip" "eip" "rip" "cs" "ds" "es" "fs" "gs" "ss" "cr0" "cr2" "cr3" "cr4" "cr8" "dr0"
    "dr1" "dr2" "dr3" "dr6" "dr7" "wsp" "lr" "pc" "fp" "xzr" "wzr" "zero" "ra" "gp" "tp" "AL" "AH"
    "AX" "EAX" "RAX" "BL" "BH" "BX" "EBX" "RBX" "CL" "CH" "CX" "ECX" "RCX" "DL" "DH" "DX" "EDX"
    "RDX" "SIL" "SI" "ESI" "RSI" "DIL" "DI" "EDI" "RDI" "SPL" "SP" "ESP" "RSP" "BPL" "BP" "EBP"
    "RBP" "IP" "EIP" "RIP" "CS" "DS" "ES" "FS" "GS" "SS" "CR0" "CR2" "CR3" "CR4" "CR8" "DR0" "DR1"
    "DR2" "DR3" "DR6" "DR7" "WSP" "LR" "PC" "FP" "XZR" "WZR" "ZERO" "RA" "GP" "TP" "$sp" "$fp" "$gp"
    "$ra" "$at" "$zero"))

; AT&T syntax
((reg) @variable.builtin
  (#lua-match? @variable.builtin "^%%"))

; numbered registers (e.g. `r8d`, `x0`, `$t0`, `fa0`)
((reg) @variable.builtin
  (#lua-match? @variable.builtin "^%$?[fF]?[abdfhkqrstvwxABDFHKQRSTVWX]%d+[bdwBDW]?$"))

; vector registers (e.g. `xmm0`)
((reg) @variable.builtin
  (#lua-match? @variable.builtin "^[xyzXYZ]?[mM][mM]%d+$"))

(meta
  kind: (_) @keyword.directive)

(meta
  kind: (_) @keyword.directive.define
  (#any-of? @keyword.directive.define ".macro" ".endm" ".purgem"))

(meta
  kind: (_) @keyword.import
  (#any-of? @keyword.import ".include" ".incbin"))

(instruction
  kind: (_) @function.builtin)

(const
  name: (word) @constant)

; Comments
[
  (line_comment)
  (block_comment)
] @comment @spell

; Literals
(int) @number

(float) @number.float

(string) @string

; Keywords
[
  "byte"
  "word"
  "dword"
  "qword"
  "ptr"
  "rel"
  "label"
  "const"
] @keyword

; Operators & Punctuation
[
  "+"
  "-"
  "*"
  "/"
  "%"
  "|"
  "^"
  "&"
] @operator

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

[
  ","
  ":"
] @punctuation.delimiter
