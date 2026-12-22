def a
  b = <<~TEXT
    one
      two
  TEXT
  c = <<~SQL
    SELECT a
    FROM b
  SQL
  d = <<TEXT
one
   two
TEXT
  e
end
