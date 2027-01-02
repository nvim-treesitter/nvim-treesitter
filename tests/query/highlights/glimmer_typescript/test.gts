import Component from '@glimmer/component';
// <- @keyword.import
//     ^^^^^^^^^ @type
//                    ^^^^^^^^^^^^^^^^^^^^ @string

interface Args {
// <- @keyword.type
//        ^^^^ @type
  name: string;
//      ^^^^^^ @type.builtin
}

export default class Hello extends Component<Args> {
// <- @keyword.import
//     ^^^^^^^ @keyword.import
//             ^^^^^ @keyword.type
//                   ^^^^^ @type
//                         ^^^^^^^ @keyword
  get upper(): string {
//    ^^^^^ @function.method
    return this.args.name.toUpperCase();
//  ^^^^^^ @keyword.return
//         ^^^^ @variable.builtin
//                        ^^^^^^^^^^^ @function.method.call
  }

  <template>
// ^^^^^^^^ @tag.builtin
    <h1 class="title">Hello</h1>
  </template>
}
