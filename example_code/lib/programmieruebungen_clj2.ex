defmodule Clojure2 do
  @moduledoc """
  Übungen zu Clojure 2
  """
  require Integer

  def filter_even([]) do
    []
  end

  def filter_even([head | tail]) do
    if Integer.is_even(head) do
      [head | filter_even(tail)]
    else
      filter_even(tail)
    end
  end

  # Aufruf:
  # Clojure2.filter([1, 2, 3, 4, 5, 6], fn x -> x > 3 end)
  def filter([], _) do
    []
  end

  def filter([head | tail], filter_by) do
    if filter_by.(head) do
      [head | filter(tail, filter_by)]
    else
      filter(tail, filter_by)
    end
  end
end
