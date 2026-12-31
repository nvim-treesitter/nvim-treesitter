((comment) @injection.content
  (#set! injection.language "comment"))

((comment) @injection.language
  . ; this is to make sure only adjacent comments are accounted for the injections
  (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+)
  (#gsub! @injection.language "/%*%s*([%w%p]+)%s*%*/" "%1"))

; #-style Comments
((comment) @injection.language
  . ; this is to make sure only adjacent comments are accounted for the injections
  (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+)
  (#gsub! @injection.language "#%s*([%w%p]+)%s*" "%1"))

(apply_expression
  function: (_) @_func
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "regex"))
  (#lua-match? @_func "^%a*%.*match$"))

(binding
  attrpath: (attrpath
    (identifier) @_path)
  expression: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "bash"))
  (#lua-match? @_path "^%a+Phase$"))

(binding
  attrpath: (attrpath
    (identifier) @_path)
  expression: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "bash"))
  (#lua-match? @_path "^pre%a+$"))

(binding
  attrpath: (attrpath
    (identifier) @_path)
  expression: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "bash"))
  (#lua-match? @_path "^post%a+$"))

(binding
  attrpath: (attrpath
    (identifier) @_path)
  expression: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "bash"))
  (#lua-match? @_path "^script$"))

(apply_expression
  function: (_) @_func
  argument: (_
    (_)*
    (_
      (_)*
      (binding
        attrpath: (attrpath
          (identifier) @_path)
        expression: (_
          [
            (string_fragment) @injection.content
            (interpolation)
            (escape_sequence)
            (dollar_escape)
          ]+
          (#set! injection.language "bash")))))
  (#lua-match? @_func "^%a*%.*writeShellApplication$")
  (#lua-match? @_path "^text$"))

(apply_expression
  function: (apply_expression
    function: (apply_expression
      function: (_) @_func))
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "bash"))
  (#lua-match? @_func "^%a*%.*runCommand%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func)
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "bash")))
  (#lua-match? @_func "^%a*%.*writeBash%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func)
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "bash")))
  (#lua-match? @_func "^%a*%.*writeDash%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func)
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "bash")))
  (#lua-match? @_func "^%a*%.*writeShellScript%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func)
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "fish")))
  (#lua-match? @_func "^%a*%.*writeFish%a*$"))

((apply_expression
  function: (apply_expression
    function: (apply_expression
      function: (_) @_func))
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "haskell")))
  (#lua-match? @_func "^%a*%.*writeHaskell%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func)
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "javascript")))
  (#lua-match? @_func "^%a*%.*writeJS%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func)
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "perl")))
  (#lua-match? @_func "^%a*%.*writePerl%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func)
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "python")))
  (#lua-match? @_func "^%a*%.*writePy%a*%d*%a*$"))

((apply_expression
  function: (_) @_func
  argument: (_
    [
      (string_fragment) @injection.content
      (interpolation)
      (escape_sequence)
      (dollar_escape)
    ]+
    (#set! injection.language "rust")))
  (#lua-match? @_func "^%a*%.*writeRust%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func
    argument: [
      (string_expression
        .
        (string_fragment) @injection.filename .)
      (indented_string_expression
        .
        (string_fragment) @injection.filename .)
    ])
  . ; only match on adjacent text, so that we can use a comment to change the language
  argument: (string_expression
    [
      [
        (string_fragment) @injection.content
        (interpolation)
        (escape_sequence)
        (dollar_escape)
      ]+
      (interpolation)
    ]+))
  ; writeText, writeTextDir (writeTextFile takes an attribute set)
  (#lua-match? @_func "^%a*%.*writeText%a*$"))

((apply_expression
  function: (apply_expression
    function: (_) @_func
    argument: [
      (string_expression
        .
        (string_fragment) @injection.filename .)
      (indented_string_expression
        .
        (string_fragment) @injection.filename .)
    ])
  . ; only match on adjacent text, so that we can use a comment to change the language
  argument: (indented_string_expression
    [
      [
        (string_fragment) @injection.content
        (interpolation)
        (escape_sequence)
        (dollar_escape)
      ]+
      (interpolation)
    ]+))
  ; writeText, writeTextDir (writeTextFile takes an attribute set)
  (#lua-match? @_func "^%a*%.*writeText%a*$"))

; (runTest) testScript
(apply_expression
  function: (_) @_func
  argument: (_
    (_)*
    (_
      (binding
        attrpath: (attrpath) @_func_name
        expression: (_
          [
            (string_fragment) @injection.content
            (interpolation)
            (escape_sequence)
            (dollar_escape)
          ]+
          (#set! injection.language "python")))
      (#eq? @_func_name "testScript")
      (#lua-match? @_func "^.*%.*runTest$"))))

; (nixosTest) testScript
(apply_expression
  function: (_) @_func
  argument: (_
    (_)*
    (_
      (binding
        attrpath: (attrpath) @_func_name
        expression: (_
          [
            (string_fragment) @injection.content
            (interpolation)
            (escape_sequence)
            (dollar_escape)
          ]+
          (#set! injection.language "python")))
      (#eq? @_func_name "testScript")
      (#lua-match? @_func "^.*%.*nixosTest$"))))

; home-manager Neovim plugin config
(attrset_expression
  (binding_set
    (binding
      attrpath: (attrpath) @_ty_attr
      (_
        .
        (string_fragment) @_ty .)
      (#eq? @_ty_attr "type")
      (#eq? @_ty "lua"))
    .
    (comment)*
    .
    (binding
      attrpath: (attrpath) @_cfg_attr
      (_
        [
          (string_fragment) @injection.content
          (interpolation)
          (escape_sequence)
          (dollar_escape)
        ]+
        (#set! injection.language "lua"))
      (#eq? @_cfg_attr "config"))))

; home-manager Neovim plugin config (attrs swapped)
(attrset_expression
  (binding_set
    (binding
      attrpath: (attrpath) @_cfg_attr
      (_
        [
          (string_fragment) @injection.content
          (interpolation)
          (escape_sequence)
          (dollar_escape)
        ]+
        (#set! injection.language "lua"))
      (#eq? @_cfg_attr "config"))
    .
    (comment)*
    .
    (binding
      attrpath: (attrpath) @_ty_attr
      (_
        .
        (string_fragment) @_ty .)
      (#eq? @_ty_attr "type")
      (#eq? @_ty "lua"))))
