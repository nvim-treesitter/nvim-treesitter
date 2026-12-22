class A
{
    string a = """
      text
        more
      """;
    string b = @"text
  more";
    string c = $"""
      text {a}
        more
      """;
    int d;
}
