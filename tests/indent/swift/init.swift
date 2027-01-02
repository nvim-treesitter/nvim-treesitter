struct Foo {
  public init(a: Int) {
    self.a = a
  }

  init() {
  }

  private init?(b: Int) {
  }

  @available(*)
  public init(c: Int) {
  }

  @objc
  convenience
  init(d: Int) {
  }
}
