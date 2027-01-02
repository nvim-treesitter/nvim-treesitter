interface Point {
  x: number;
  y: number;
}

enum Color {
  Red,
  Green,
}

type Options = {
  name: string;
  nested: {
    flag: boolean;
  };
};

class Shape<T> {
  private items: T[] = [];

  add(item: T): void {
    this.items.push(item);
  }
}

function area(p: Point, opts: Options): number {
  const scale =
    opts.nested.flag
      ? 2
      : 1;
  return p.x * p.y * scale;
}
