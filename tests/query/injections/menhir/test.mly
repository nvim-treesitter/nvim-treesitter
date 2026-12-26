%{ let zero = 0 %}
//     ^^^^ @ocaml
%token <int> INT
%start <int> main

%%

main:
| i = INT { succ i }
//          ^^^^ @ocaml
//    ^^^ !@ocaml
