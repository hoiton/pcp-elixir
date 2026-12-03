# Clojure Woche 3, Aufgabe 3
# Unendliche Folgen mit lazy Funktionen

# Gerade Zahlen: 2, 4, 6, ...
evens = Stream.iterate(2, fn n -> n + 2 end)

# Dreierpotenzen: 1, 3, 9, 27, ...
powers_of_three = Stream.iterate(3, fn n -> n * 3 end)

# 1, 3, 7, 15, 31, ... (mal 2 plus 1)
doubled_plus_one = Stream.iterate(1, fn n -> n * 2 + 1 end)


# Fibonacci: 1, 1, 2, 3, 5, ...
# Der Zustand ist ein Tupel {a, b}, Pattern Matching zerlegt es
fibonacci =
  Stream.iterate({1, 1}, fn {a, b} -> {b, a + b} end)
  |> Stream.map(fn {a, _} -> a end)

IO.inspect(Enum.take(evens, 10), label: "Evens")
IO.inspect(Enum.take(powers_of_three, 10), label: "Powers of 3")
IO.inspect(Enum.take(doubled_plus_one, 20), label: "2^n - 1")
IO.inspect(Enum.take(fibonacci, 10), label: "Fibonacci")
