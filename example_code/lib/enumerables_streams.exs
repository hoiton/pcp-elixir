# Beispielcode für Enumerables (eager) und Streams (lazy)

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
