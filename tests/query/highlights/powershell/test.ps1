# A script
[int]$limit = 10
#^^^ @type.builtin
#    ^^^^^^ @variable
#           ^ @operator
#             ^^ @number

function Get-Thing {
# <- @keyword.function
#        ^^^^^^^^^ @function
    param([string]$Name = "x`n")
#          ^^^^^^ @type.builtin
#                 ^^^^^ @variable.parameter
    foreach ($i in $items) {
#   ^^^^^^^ @keyword.repeat
#               ^^ @keyword.repeat
        if ($i -gt 1.5 -and $true) {
#       ^^ @keyword.conditional
#              ^^^ @operator
#                  ^^^ @number.float
#                           ^^^^^ @boolean
            Write-Host "a" -NoNewline
#           ^^^^^^^^^^ @function.builtin
#                      ^^^ @string
#                          ^^^^^^^^^^ @variable.parameter.builtin
        }
    }
    try { $x.Run($null) } catch { throw }
#   ^^^ @keyword.exception
#            ^^^ @function.call
#                ^^^^^ @variable.builtin
#                         ^^^^^ @keyword.exception
#                                 ^^^^^ @keyword.exception
    return $this
#   ^^^^^^ @keyword.return
}
