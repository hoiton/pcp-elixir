quadrate = for n <- 1..6, rem(n, 2) == 0, do: n * n
# [4, 16, 36]
IO.inspect(quadrate, label: "Quadrate der geraden Zahlen")

paare = for x <- 1..2, y <- [:a, :b], do: {x, y}
# [{1, :a}, {1, :b}, {2, :a}, {2, :b}]
IO.inspect(paare, label: "Erzeugt alle möglichen Kombinationen")

personen = [{"Anna", 23}, {"Peter", 25}]
alter = for {name, jahre} <- personen, into: %{}, do: {name, jahre}
# %{"Anna" => 23, "Peter" => 25}
IO.inspect(alter, label: "Mapping in eine Map mit into (andere Datenstruktur)")

filtered = for n <- [1, 2, 2, 3], uniq: true, do: n
# [1, 2, 3]
IO.inspect(filtered, label: "Filtert Unique Values")

sum =
  for n <- 1..5, reduce: 0 do
    acc -> acc + n
  end

# 15
IO.inspect(sum, label: "Summiert alle Zahlen mit einem Akkumulator")
