(comment) @comment @spell

(conditional
  (_
    [
      "ifeq"
      "else"
      "ifneq"
      "ifdef"
      "ifndef"
    ] @keyword.conditional)
  "endif" @keyword.conditional)

(rule
  (targets
    (word) @function))

(rule
  (targets) @_target
  (prerequisites
    (word) @function
    (#eq? @_target ".PHONY")))

(rule
  (targets
    (word) @function.builtin
    (#any-of? @function.builtin
      ".DEFAULT" ".SUFFIXES" ".DELETE_ON_ERROR" ".EXPORT_ALL_VARIABLES" ".IGNORE" ".INTERMEDIATE"
      ".LOW_RESOLUTION_TIME" ".NOTPARALLEL" ".ONESHELL" ".PHONY" ".POSIX" ".PRECIOUS" ".SECONDARY"
      ".SECONDEXPANSION" ".SILENT" ".SUFFIXES")))

(rule
  [
    "&:"
    ":"
    "::"
    "|"
  ] @punctuation.delimiter)

[
  "export"
  "unexport"
  "override"
  "private"
] @keyword.modifier

(include_directive
  [
    "include"
    "-include"
    "sinclude"
  ] @keyword.import
  filenames: (list
    (word) @string.special.path))

(variable_assignment
  name: (word) @variable
  [
    "?="
    ":="
    "::="
    ; ":::="
    "+="
    "="
  ] @operator)

(shell_assignment
  name: (word) @variable
  "!=" @operator)

(define_directive
  "define" @keyword
  name: (word) @variable
  [
    "="
    ":="
    "::="
    ; ":::="
    "?="
    "!="
  ]? @operator
  "endef" @keyword)

(variable_assignment
  (word) @variable.builtin
  (#any-of? @variable.builtin
    ".DEFAULT_GOAL" ".EXTRA_PREREQS" ".FEATURES" ".INCLUDE_DIRS" ".RECIPEPREFIX" ".SHELLFLAGS"
    ".VARIABLES" "MAKEARGS" "MAKEFILE_LIST" "MAKEFLAGS" "MAKE_RESTARTS" "MAKE_TERMERR"
    "MAKE_TERMOUT" "SHELL"))

(variable_reference
  (word) @variable)

(variable_reference
  [
    "$"
    "$$"
    "("
    ")"
    "{"
    "}"
  ] @punctuation.special)

(shell_function
  [
    "$"
    "("
    ")"
  ] @punctuation.special
  "shell" @function.builtin)

(function_call
  [
    "$"
    "("
    ")"
  ] @punctuation.special)

(substitution_reference
  [
    "$"
    "$$"
    "("
    ")"
    "{"
    "}"
  ] @punctuation.special)

(automatic_variable
  "$"
  _ @variable.builtin
  (#set! priority 105))

(automatic_variable
  [
    "$"
    "$$"
    "("
    ")"
    "{"
    "}"
  ] @punctuation.special
  (#set! priority 105))

(recipe_line
  [
    "@"
    "-"
    "+"
  ] @punctuation.special)

(function_call
  [
    "subst"
    "patsubst"
    "strip"
    "findstring"
    "filter"
    "filter-out"
    "sort"
    "word"
    "words"
    "wordlist"
    "firstword"
    "lastword"
    "dir"
    "notdir"
    "suffix"
    "basename"
    "addsuffix"
    "addprefix"
    "join"
    "wildcard"
    "realpath"
    "abspath"
    "error"
    "warning"
    "info"
    "origin"
    "flavor"
    "foreach"
    "if"
    "or"
    "and"
    "call"
    "eval"
    "file"
    "value"
    "let"
  ] @function.builtin)

"\\" @punctuation.special
