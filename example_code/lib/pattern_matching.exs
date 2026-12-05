# Beispielcode für pattern matching
# case Float.parse(input): {amount} passt nur, wenn die ganze Eingabe eine Zahl(float
# ist. _ fängt den Rest ab
# Atom :ok oder : error entscheidet, welche Klausel läuft
# Klauseln werden von oben nach unten abgearbeitet
# Guards when für Bedingungen z.B. >= 100

defmodule Order do
  def message({:ok, amount}) when amount >= 100,
    do: "order of #{amount} CHF, free shipping"

  def message({:ok, amount}),
    do: "order of #{amount} CHF, shipping CHF 7"

  def message({:error, reason}),
    do: "order failed: #{reason}"
end

input = IO.gets("Amount in CHF: ") |> String.trim()

result =
  case Float.parse(input) do
    {amount, ""} when amount > 0 -> {:ok, amount}
    _ -> {:error, "invalid amount"}
  end

IO.puts(Order.message(result))
