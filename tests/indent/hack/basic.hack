<?hh

namespace Example;

enum Color: int {
  Red = 1;
  Green = 2;
}

interface Shape {
  public function area(): float;
}

final class Circle implements Shape {
  public function __construct(
    private float $radius,
  ) {}

  public function area(): float {
    if ($this->radius < 0.0) {
      throw new \Exception(
        'negative radius',
      );
    } else {
      $values = vec[
        1,
        2,
      ];
      foreach ($values as $v) {
        echo $v;
      }
    }
    switch ($this->radius) {
      case 0.0:
        return 0.0;
      default:
        break;
    }
    $f = ($x) ==> {
      return $x * 2;
    };
    return $this
      ->scale(2.0)
      ->radius;
  }
}
