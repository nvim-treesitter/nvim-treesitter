cmake_minimum_required(VERSION 3.20)
# <- @function.builtin
#                      ^^^^^^^ @constant
#                     ^ @punctuation.bracket

set(SOURCES main.c "${CMAKE_SOURCE_DIR}/a.c")
#   ^^^^^^^ @variable
#                     ^^^^^^^^^^^^^^^^ @variable

if(NOT WIN32 AND ON)
# <- @keyword.conditional
#  ^^^ @keyword.operator
#            ^^^ @keyword.operator
#                ^^ @boolean
  message(STATUS "hello\n")
# ^^^^^^^ @function.builtin
#                ^^^^^^ @string
#                      ^^ @string.escape
elseif(DEFINED ENV{HOME})
# <- @keyword.conditional
endif()
# <- @keyword.conditional

foreach(f IN LISTS SOURCES)
# <- @keyword.repeat
#         ^^ @keyword.repeat
#            ^^^^^ @keyword.repeat
endforeach()

function(add_thing name)
# <- @keyword.function
#        ^^^^^^^^^ @function
#                  ^^^^ @variable.parameter
  return()
# ^^^^^^ @keyword.return
endfunction()
