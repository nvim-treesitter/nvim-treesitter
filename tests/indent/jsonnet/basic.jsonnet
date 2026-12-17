local lib = import 'lib.libsonnet';

local greet(name) =
  'Hello, ' + name;

{
  name: 'example',
  tags: [
    'a',
    'b',
  ],
  nested: {
    value: if lib.enabled then
      1
    else
      2,
    items: [
      x * 2
      for x in [1, 2, 3]
    ],
  },
  greeting: greet(
    'world'
  ),
}
