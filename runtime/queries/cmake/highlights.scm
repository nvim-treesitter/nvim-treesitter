(normal_command
  (identifier)
  (argument_list
    (argument
      (unquoted_argument)) @constant)
  (#lua-match? @constant "^[%u@][%u%d_]+$"))

[
  (quoted_argument)
  (bracket_argument)
] @string

(variable) @variable

[
  (bracket_comment)
  (line_comment)
] @comment @spell

(normal_command
  (identifier) @function.call)

[
  "ENV"
  "CACHE"
] @module

[
  "$"
  "{"
  "}"
] @punctuation.special

[
  "("
  ")"
] @punctuation.bracket

[
  (function)
  (endfunction)
  (macro)
  (endmacro)
] @keyword.function

[
  (if)
  (elseif)
  (else)
  (endif)
] @keyword.conditional

[
  (foreach)
  (endforeach)
  (while)
  (endwhile)
] @keyword.repeat

(foreach_command
  (argument_list
    (argument) @keyword.repeat)
  (#any-of? @keyword.repeat "IN" "LISTS" "ITEMS" "RANGE" "ZIP_LISTS"))

(normal_command
  (identifier) @keyword.repeat
  (#any-of? @keyword.repeat "continue" "CONTINUE" "break" "BREAK"))

(normal_command
  (identifier) @keyword.return
  (#any-of? @keyword.return "return" "RETURN"))

(function_command
  (function)
  (argument_list
    .
    (argument) @function
    (argument)* @variable.parameter))

(macro_command
  (macro)
  (argument_list
    .
    (argument) @function.macro
    (argument)* @variable.parameter))

(block_def
  (block_command
    (block) @function.builtin
    (argument_list
      (argument
        (unquoted_argument) @constant))
    (#any-of? @constant "SCOPE_FOR" "POLICIES" "VARIABLES" "PROPAGATE"))
  (endblock_command
    (endblock) @function.builtin))

;
((argument) @boolean
  (#any-of? @boolean
    "1" "0" "ON" "on" "YES" "yes" "TRUE" "true" "Y" "y" "OFF" "off" "NO" "no" "FALSE" "false" "N"
    "n" "IGNORE" "ignore" "NOTFOUND" "notfound"))

;
((argument) @boolean
  (#lua-match? @boolean "%-NOTFOUND$"))

;
((argument) @boolean
  (#lua-match? @boolean "%-notfound$"))

;
(if_command
  (if)
  (argument_list
    (argument) @keyword.operator)
  (#any-of? @keyword.operator
    "NOT" "AND" "OR" "COMMAND" "POLICY" "TARGET" "TEST" "DEFINED" "IN_LIST" "EXISTS" "IS_NEWER_THAN"
    "IS_DIRECTORY" "IS_SYMLINK" "IS_ABSOLUTE" "MATCHES" "LESS" "GREATER" "EQUAL" "LESS_EQUAL"
    "GREATER_EQUAL" "STRLESS" "STRGREATER" "STREQUAL" "STRLESS_EQUAL" "STRGREATER_EQUAL"
    "VERSION_LESS" "VERSION_GREATER" "VERSION_EQUAL" "VERSION_LESS_EQUAL" "VERSION_GREATER_EQUAL"))

(elseif_command
  (elseif)
  (argument_list
    (argument) @keyword.operator)
  (#any-of? @keyword.operator
    "NOT" "AND" "OR" "COMMAND" "POLICY" "TARGET" "TEST" "DEFINED" "IN_LIST" "EXISTS" "IS_NEWER_THAN"
    "IS_DIRECTORY" "IS_SYMLINK" "IS_ABSOLUTE" "MATCHES" "LESS" "GREATER" "EQUAL" "LESS_EQUAL"
    "GREATER_EQUAL" "STRLESS" "STRGREATER" "STREQUAL" "STRLESS_EQUAL" "STRGREATER_EQUAL"
    "VERSION_LESS" "VERSION_GREATER" "VERSION_EQUAL" "VERSION_LESS_EQUAL" "VERSION_GREATER_EQUAL"))

(normal_command
  (identifier) @function.builtin
  (#any-of? @function.builtin
    "cmake_host_system_information" "CMAKE_HOST_SYSTEM_INFORMATION" "cmake_language"
    "CMAKE_LANGUAGE" "cmake_minimum_required" "CMAKE_MINIMUM_REQUIRED" "cmake_parse_arguments"
    "CMAKE_PARSE_ARGUMENTS" "cmake_path" "CMAKE_PATH" "cmake_policy" "CMAKE_POLICY" "configure_file"
    "CONFIGURE_FILE" "execute_process" "EXECUTE_PROCESS" "file" "FILE" "find_file" "FIND_FILE"
    "find_library" "FIND_LIBRARY" "find_package" "FIND_PACKAGE" "find_path" "FIND_PATH"
    "find_program" "FIND_PROGRAM" "foreach" "FOREACH" "get_cmake_property" "GET_CMAKE_PROPERTY"
    "get_directory_property" "GET_DIRECTORY_PROPERTY" "get_filename_component"
    "GET_FILENAME_COMPONENT" "get_property" "GET_PROPERTY" "include" "INCLUDE" "include_guard"
    "INCLUDE_GUARD" "list" "LIST" "macro" "MACRO" "mark_as_advanced" "MARK_AS_ADVANCED" "math"
    "MATH" "message" "MESSAGE" "option" "OPTION" "separate_arguments" "SEPARATE_ARGUMENTS" "set"
    "SET" "set_directory_properties" "SET_DIRECTORY_PROPERTIES" "set_property" "SET_PROPERTY"
    "site_name" "SITE_NAME" "string" "STRING" "unset" "UNSET" "variable_watch" "VARIABLE_WATCH"
    "add_compile_definitions" "ADD_COMPILE_DEFINITIONS" "add_compile_options" "ADD_COMPILE_OPTIONS"
    "add_custom_command" "ADD_CUSTOM_COMMAND" "add_custom_target" "ADD_CUSTOM_TARGET"
    "add_definitions" "ADD_DEFINITIONS" "add_dependencies" "ADD_DEPENDENCIES" "add_executable"
    "ADD_EXECUTABLE" "add_library" "ADD_LIBRARY" "add_link_options" "ADD_LINK_OPTIONS"
    "add_subdirectory" "ADD_SUBDIRECTORY" "add_test" "ADD_TEST" "aux_source_directory"
    "AUX_SOURCE_DIRECTORY" "build_command" "BUILD_COMMAND" "create_test_sourcelist"
    "CREATE_TEST_SOURCELIST" "define_property" "DEFINE_PROPERTY" "enable_language" "ENABLE_LANGUAGE"
    "enable_testing" "ENABLE_TESTING" "export" "EXPORT" "fltk_wrap_ui" "FLTK_WRAP_UI"
    "get_source_file_property" "GET_SOURCE_FILE_PROPERTY" "get_target_property"
    "GET_TARGET_PROPERTY" "get_test_property" "GET_TEST_PROPERTY" "include_directories"
    "INCLUDE_DIRECTORIES" "include_external_msproject" "INCLUDE_EXTERNAL_MSPROJECT"
    "include_regular_expression" "INCLUDE_REGULAR_EXPRESSION" "install" "INSTALL" "link_directories"
    "LINK_DIRECTORIES" "link_libraries" "LINK_LIBRARIES" "load_cache" "LOAD_CACHE" "project"
    "PROJECT" "remove_definitions" "REMOVE_DEFINITIONS" "set_source_files_properties"
    "SET_SOURCE_FILES_PROPERTIES" "set_target_properties" "SET_TARGET_PROPERTIES"
    "set_tests_properties" "SET_TESTS_PROPERTIES" "source_group" "SOURCE_GROUP"
    "target_compile_definitions" "TARGET_COMPILE_DEFINITIONS" "target_compile_features"
    "TARGET_COMPILE_FEATURES" "target_compile_options" "TARGET_COMPILE_OPTIONS"
    "target_include_directories" "TARGET_INCLUDE_DIRECTORIES" "target_link_directories"
    "TARGET_LINK_DIRECTORIES" "target_link_libraries" "TARGET_LINK_LIBRARIES" "target_link_options"
    "TARGET_LINK_OPTIONS" "target_precompile_headers" "TARGET_PRECOMPILE_HEADERS" "target_sources"
    "TARGET_SOURCES" "try_compile" "TRY_COMPILE" "try_run" "TRY_RUN" "ctest_build" "CTEST_BUILD"
    "ctest_configure" "CTEST_CONFIGURE" "ctest_coverage" "CTEST_COVERAGE"
    "ctest_empty_binary_directory" "CTEST_EMPTY_BINARY_DIRECTORY" "ctest_memcheck" "CTEST_MEMCHECK"
    "ctest_read_custom_files" "CTEST_READ_CUSTOM_FILES" "ctest_run_script" "CTEST_RUN_SCRIPT"
    "ctest_sleep" "CTEST_SLEEP" "ctest_start" "CTEST_START" "ctest_submit" "CTEST_SUBMIT"
    "ctest_test" "CTEST_TEST" "ctest_update" "CTEST_UPDATE" "ctest_upload" "CTEST_UPLOAD"))

(normal_command
  (identifier) @_function
  (argument_list
    .
    (argument) @variable)
  (#any-of? @_function "set" "SET"))

(normal_command
  (identifier) @_function
  (#any-of? @_function "set" "SET")
  (argument_list
    .
    (argument)
    ((argument) @_cache @keyword.modifier
      .
      (argument) @_type @type
      (#eq? @_cache "CACHE")
      (#any-of? @_type "BOOL" "FILEPATH" "PATH" "STRING" "INTERNAL"))))

(normal_command
  (identifier) @_function
  (#any-of? @_function "unset" "UNSET")
  (argument_list
    .
    (argument)
    (argument) @keyword.modifier
    (#any-of? @keyword.modifier "CACHE" "PARENT_SCOPE")))

(normal_command
  (identifier) @_function
  (#any-of? @_function "list" "LIST")
  (argument_list
    .
    (argument) @constant
    (#any-of? @constant "LENGTH" "GET" "JOIN" "SUBLIST" "FIND")
    .
    (argument) @variable
    (argument) @variable .))

(normal_command
  (identifier) @_function
  (#any-of? @_function "list" "LIST")
  (argument_list
    .
    (argument) @constant
    .
    (argument) @variable
    (#any-of? @constant
      "APPEND" "FILTER" "INSERT" "POP_BACK" "POP_FRONT" "PREPEND" "REMOVE_ITEM" "REMOVE_AT"
      "REMOVE_DUPLICATES" "REVERSE" "SORT")))

(normal_command
  (identifier) @_function
  (#any-of? @_function "list" "LIST")
  (argument_list
    .
    (argument) @_transform @constant
    .
    (argument) @variable
    .
    (argument) @_action @constant
    (#eq? @_transform "TRANSFORM")
    (#any-of? @_action "APPEND" "PREPEND" "TOUPPER" "TOLOWER" "STRIP" "GENEX_STRIP" "REPLACE")))

(normal_command
  (identifier) @_function
  (#any-of? @_function "list" "LIST")
  (argument_list
    .
    (argument) @_transform @constant
    .
    (argument) @variable
    .
    (argument) @_action @constant
    .
    (argument)? @_selector @constant
    (#eq? @_transform "TRANSFORM")
    (#any-of? @_action "APPEND" "PREPEND" "TOUPPER" "TOLOWER" "STRIP" "GENEX_STRIP" "REPLACE")
    (#any-of? @_selector "AT" "FOR" "REGEX")))

(normal_command
  (identifier) @_function
  (#any-of? @_function "list" "LIST")
  (argument_list
    .
    (argument) @_transform @constant
    (argument) @constant
    .
    (argument) @variable
    (#eq? @_transform "TRANSFORM")
    (#eq? @constant "OUTPUT_VARIABLE")))

(escape_sequence) @string.escape

((source_file
  .
  (line_comment) @keyword.directive @nospell)
  (#lua-match? @keyword.directive "^#!/"))
