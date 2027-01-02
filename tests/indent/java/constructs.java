public class Foo<T>
  extends Bar<T>
  implements Baz, Qux {
  private final Map<String, List<String>> values =
    new HashMap<>();

  private final int[] numbers = {
    1, 2,
  };

  @Override
  public <A, B>
    Map<A, B> convert(
      A a,
      B b)
    throws IOException {
    return new HashMap<>();
  }

  void header(
    int a, int b) throws IOException {
    for (int i = 0;
      i < a;
      i++) {
      call(i);
    }

    for (Entry<String, String> entry :
      map.entrySet()) {
      call(entry);
    }

    if (a > 1
      && b > 1) {
      call(a);
    } else if (a > 2
      || b > 2) {
      call(b);
    }

    while (a > 1
      && b > 1) {
      call(a);
    }

    try (Reader reader = open(a);
      Writer writer = open(b)) {
      call(reader);
    } catch (IOException
      | RuntimeException e) {
      call(e);
    } finally {
      close();
    }
  }

  int withoutBraces(int a) {
    if (a > 1)
      return 1;
    else if (a > 2)
      return 2;
    else
      call(a);

    for (int i = 0; i < a; i++)
      call(i);

    for (String s : strings)
      if (s.isEmpty())
        call(s);

    while (a > 1)
      a--;

    do
      a++;
    while (a < 1);
    return a;
  }

  int choose(int a) {
    switch (a) {
      case 1:
      case 2:
        call(a);
        break;
      case 3: {
        call(a);
      }
      default:
        return 1;
    }

    int b = switch (a) {
      case 1 -> 2;
      case 2 ->
        call(a);
      case 3 -> {
        yield 4;
      }
      default -> throw new IllegalStateException();
    };

    b = a > 1
      ? 1
      : 2;

    return a > 1
      && b > 1
      || call(
        a,
        a > 1
          ? 2
          : 3);
  }

  void expressions() {
    String text = """
        text
      block
      """;

    list.stream()
      .map(x -> x + 1)
      .filter(x -> {
        return x > 1;
      })
      .forEach(x ->
        call(x));

    throw new IllegalStateException(
      "a"
        + "b");
  }
}

record Point(
  int x,
  int y)
  implements Shape {
  Point {
    call(x);
  }
}

sealed interface Shape
  permits Point {
}
