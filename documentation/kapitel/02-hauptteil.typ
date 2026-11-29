= Fokuspunkte
// Hauptteil: Die Sprache vorstellen (eure 3 bis 7 Fokuspunkte, inkl. Verweise auf euren Demo-Code)

== Actor Model

Das Actor Model ist ein Programmiermodel für nebenläufige und verteilte Systeme.
Das System besteht dabei aus unabhängigen Actors,  welche nur mittels Messages miteinander kommunizieren (kein shared State).

== Abgrenzung zu Erlang

Elixir basiert auf der Erlang Virtual Machine (BEAM) und teilt viele grundlegende Eigenschaften mit Erlang.
Beide Sprachen sind funktional, dynamisch typisiert und auf nebenläufige, fehlertolerante und verteilte Systeme ausgelegt.

| Eigenschaft        | Elixir          | Erlang                    |
| ------------------ | --------------- | ------------------------- |
| Veröffentlichung   | 2012            | 1986 (Entwicklungsbeginn) |
| Syntax             | Ruby-inspiriert | Prolog-inspiriert         |
| Laufzeitumgebung   | BEAM            | BEAM                      |
| Metaprogrammierung | Makros          | Parse Transforms          |
| Build-Tool         | Mix             | Rebar3                    |
| Paketverwaltung    | Hex             | Hex                       |
| Pipe-Operator      | ✅              | ❌                       |

Elixir bietet eine modernere Syntax sowie zusätzliche Sprachkonstrukte wie den Pipe-Operator und Makros, welche die Entwicklung und Lesbarkeit von Anwendungen erleichtern können.

Da beide Sprachen auf der BEAM laufen, sind sie vollständig interoperabel. Elixir kann Erlang-Module und deren Funktionen direkt aufrufen:

```elixir
:math.sqrt(16)
# 4.0
```

Elixir ist somit kein Ersatz für Erlang, sondern eine alternative Sprache innerhalb desselben Ökosystems, welche dessen bewährte Infrastruktur und das OTP-Framework nutzt.

== Comprehensions and into-option

== Pattern Matching <patternMatching>
In Elixir ist `=` der Match-Operator. Eine Variable kann nur auf der linken Seite von `=` gebunden werden.

```elixir
x = 1
1 = x      # passt
2 = x      # ** (MatchError) no match of right hand side value: 1
```

=== Datenstrukturen zerlegen
Der Match-Operator eignet sich auch dazu komplexere Datentypen zu zerlegen. So können beispielsweise Musterabgleiche für Tupel durchgeführt werden:

```elixir
{a, b, c} = {:hello, "world", 42}       # a = :hello, b = "world", c = 42
{a, b, c} = {:hello, "world"}           # MatchError, Grösse passt nicht
{:ok, result} = {:ok, 13}               # result = 13
{:ok, result} = {:error, :oops}         # MatchError, :ok passt nicht
```

=== Pin-Operator `^`
Variablen können neu gebunden werden. Mit `^` wird stattdessen gegen
den bestehenden Wert verglichen.

```elixir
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

  [*Guards mit when*], [Bedingungen, z.B. `>=100`],
)

== Enumerables and Streams <enum>

=== Enumerables
Das Enum-Modul bietet eine Vielzahl von Funktionen zum Transformieren, Sortieren, Gruppieren, Filtern und Abrufen von Elementen aus Enumerables. Alle Funktinen siind *eager*. Die meisten Funktiono erwarten ein enumberable und returnen eine list.

Beispil enumerables: maps, lists, ranges (z.B. `1..10`)

Beispiel Funktionen: map, filter, sum

```elixir
1..5
|> Enum.map(&(&1 * 2))            # [2, 4, 6, 8, 10]
|> Enum.filter(&(&1 > 4))         # [6, 8, 10]
|> Enum.sum()                     # 24
```

=== Streams
Als Alternative zum Modul Enum bietet Elixir das Modul Stream für lazy Operationen. Streams ist selber auch ein Enumerable. Viele Funktionen wie map und filter gibt es auch in Stream.

```elixir
1..5
|> Stream.map(&(&1 * 2))
|> Stream.filter(&(&1 > 4))
|> Enum.sum()                     # 24
```

=== Async mit `Task.async_stream`
Jedes Element wird parallel in einem eigenen Prozess verarbeitet.

```elixir
1..5
|> Task.async_stream(fn x -> Process.sleep(1000); x * 2 end)
|> Enum.map(fn {:ok, wert} -> wert end)   # [2, 4, 6, 8, 10]
```
//TODO - Actor Model?

== Macros and Quotes
