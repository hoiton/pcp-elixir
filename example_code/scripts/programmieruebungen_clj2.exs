zahlen = [1, 2, 3, 4, 5, 6]
IO.inspect(Clojure2.filter_even(zahlen), label: "Gerade Zahlen")
IO.inspect(Clojure2.filter(zahlen, fn x -> x > 3 end), label: "Zahlen grösser als 3")
