system "echo a"
#       ^^^^ @bash
files = system("ls -l")
#               ^^ @bash
# <- !@bash
date = `date +%s`
#            ^^^ @bash
! mkdir out
# ^^^^^ @bash
