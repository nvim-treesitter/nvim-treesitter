printf "%s items\n" 3
#       ^^ @printf
# <- !@printf
[[ $a =~ ^b+$ ]]
#         ^^^ @regex
#  ^^ !@regex
bind '"\C-a": beginning-of-line'
#             ^^^^^^^^^^^^^^^^^ @readline
cat <<LUA
local a = 1
LUA
#     ^ @lua
