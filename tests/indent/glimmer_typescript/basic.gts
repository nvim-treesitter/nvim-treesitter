import Component from '@glimmer/component';

interface Args {
  name: string;
}

export default class Hello extends Component<Args> {
  get upper(): string {
    if (this.args.name) {
      return 'a';
    }
    return this.args.name.toUpperCase();
  }

  <template>
    <div class="a">
      <h1>{{this.upper}}</h1>
    </div>
  </template>
}
