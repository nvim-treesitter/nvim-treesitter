package app

class Point(x: Int) extends Shape {
  private val limit = 10

  def add(other: Int): Int = {
    for (i <- 0 until limit) {
      println(i)
    }
    other match {
      case 1 => 2
      case _ => 3
    }
    call(
      1,
      2
    )
  }
}
