defmodule ExampleCodeTest do
  use ExUnit.Case
  doctest ExampleCode

  test "greets the world" do
    assert ExampleCode.hello() == :world
  end
end
