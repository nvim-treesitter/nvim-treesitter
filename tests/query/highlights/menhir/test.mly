%token <int> INT
// <- @keyword
//           ^^^ @constant
%token PLUS EOF
%left PLUS
// <- @keyword
//    ^^^^ @constant
%start <int> main
// <- @keyword

%%

%public main:
// <- @keyword
//      ^^^^ @function
| e = expr; EOF { e }
// <- @punctuation.delimiter
//  ^ @operator
//          ^^^ @constant

expr:
// <- @function
| i = INT { i }
| a = expr; PLUS; b = expr %prec PLUS { a + b }
//                         ^^^^^ @keyword
