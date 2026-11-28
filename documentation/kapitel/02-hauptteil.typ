= Fokuspunkte
// Hauptteil: Die Sprache vorstellen (eure 3 bis 7 Fokuspunkte, inkl. Verweise auf euren Demo-Code)

== Pattern Matching <patternMatching>
In Elixir ist `=` der Match-Operator. Eine Variable kann nur auf der linken Seite von `=` gebunden werden. 

```Elixir
x = 1
1 = x      # 1
2 = x      # ** (MatchError) no match of right hand side value: 1
```

=== Datenstrukturen zerlegen
Der Match-Operator eignet sich auch dazu komplexere Datentypen zu zerlegen. So können beispielsweise Musterabgleiche für Tupel durchgeführt werden: 

```Elixir
{a, b, c} = {:hello, "world", 42}       # a = :hello, b = "world", c = 42
{a, b, c} = {:hello, "world"}           # MatchError, Grösse passt nicht
{:ok, result} = {:ok, 13}               # result = 13
{:ok, result} = {:error, :oops}         # MatchError, :ok passt nicht
```

=== Pin-Operator `^`
Variablen können neu gebunden werden. Mit `^` wird stattdessen gegen
den bestehenden Wert verglichen. 

```Elixir
x = 1
^x = 2                    # MatchError, entspricht 1 = 2
{y, ^x} = {2, 1}          # y = 2
{y, ^x} = {2, 2}          # MatchError
```

=== Beispielcode
File: `pattern_matching.exs`
#table(
columns: (auto, 1fr),
inset: 8pt,
stroke: none,
fill: (_, y) => if calc.odd(y) { rgb("#8847b9").lighten(90%) },
[*Code*], [*Beschreibung*],
[*`case Float.parse(input)`*],
[{amount, ""} passt nur, wenn die ganze Eingabe eine Zahl (float) ist.
`_` fängt den Rest ab],
[*Funktionsköpfe von message*],
[Atom :ok oder :error entscheidet, welche Klausel läuft.
Klauseln werden von oben nach unten abgearbeitet.],
[*Guards mit when*],
[Bedingungen, z.B. `>100`],
)

== Enumerables and Streams <enum>

== Macros and Quotes