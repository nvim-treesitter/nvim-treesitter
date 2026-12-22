const name: string = 'a';
//    ^^^^ !@glimmer

const Hello = <template><p>{{name}}</p></template>;
//                      ^^^ @glimmer
//                         ^^^^^^^^ @glimmer
//    ^^^^^ !@glimmer
