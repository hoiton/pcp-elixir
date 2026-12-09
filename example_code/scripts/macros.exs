# Beispielcode zu Macros

defmodule MyMacro do
  # Macro Beispiel als Debug Werkzeug
  defmacro debug(expr) do
    # Macro.to_string wandelt den AST (übergebener Ausdruck) in lesbaren Text um
    code = Macro.to_string(expr)

    # quote baut den Code, der an der Aufrufstelle eingesetzt wird: Er gibt "Code = Wert" aus und liefert den Wert zurück
    quote do
      value = unquote(expr)
      # unquote setzt code ein
      IO.puts("#{unquote(code)} = #{inspect(value)}")
      value
    end
  end

  # Macro Beispiel: Ausführen wenn die Bedingung nicht wahr ist
  defmacro my_unless(condition, do: block) do
    quote do
      if !unquote(condition), do: unquote(block)
    end
  end

  # Zum Vergleich als Funktion
  def unless_fn(condition, block) do
    if !condition, do: block
  end
end

# Demo Programm
defmodule Demo do
  # nur das Macro braucht das
  require MyMacro

  def run do
    MyMacro.debug(1 + 2 * 3)
    MyMacro.debug(String.upcase("hi"))

    # Code wird nicht ausgeführt, wie erwartet
    # mit false würde es ausgewertet
    MyMacro.my_unless(true, do: IO.puts("Makro: wird NICHT ausgegeben"))
    # funktioniert nicht wie erwartet
    # bei einer Funktion werden zuerst alle Argumente ausgewertet (analog java)
    MyMacro.unless_fn(true, IO.puts("Funktion: wird ausgegeben"))
  end
end

Demo.run()
