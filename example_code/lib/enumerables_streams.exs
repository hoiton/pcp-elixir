# Beispielcode für Enumerables (eager) und Streams (lazy)

# Quadrieren von Zahlen von 1 bis 10
# zahlen über 20 werden gefiltert
# zwei Zahlen werden genommen und geprintet

# Enum: in der Ausgabe sieht man, dass alles ausgerechnet wird

# Stream: es wird nur das berechnet, was benötigt wird


square = fn n ->
  IO.puts("  computing #{n} * #{n}")
  n * n
end

IO.puts("Enum:")

1..10
|> Enum.map(square)
|> Enum.filter(fn x -> x > 20 end)
|> Enum.take(2)
|> IO.inspect(label: "Result")

IO.puts("\nStream:")

1..10
|> Stream.map(square)
|> Stream.filter(fn x -> x > 20 end)
|> Enum.take(2)
|> IO.inspect(label: "Result")
