object A {
  val a = """
      text
        more
    """
  val b = s"""
      |text $a
      |  more
      |""".stripMargin
  foo()
}
