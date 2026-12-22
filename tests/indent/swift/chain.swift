struct Foo: View {
  var body: some View {
    VStack {
      Text("a")
    }
    .padding()
    .frame(width: 1)

    List { item in
      Text(item)
    }
    .onAppear {
      load()
    }

    Group {
    }
    .sheet(
      isPresented: $shown
    )

    let x = items
      .map(
        transform
      )
  }
}
