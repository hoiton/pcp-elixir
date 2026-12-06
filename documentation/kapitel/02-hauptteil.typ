= Fokuspunkte
// Hauptteil: Die Sprache vorstellen (eure 3 bis 7 Fokuspunkte, inkl. Verweise auf euren Demo-Code)

== Actor Model <actor>

Das Actor Model ist ein Programmiermodel für nebenläufige und verteilte Systeme.
Das System besteht dabei aus unabhängigen Actors, welche nur mittels Messages miteinander kommunizieren.
Die Messages werden Asynchron abgearbeitet, Absender müssen also nicht auf die Verarbeitung warten.
Die einzelnen Actors haben keinen shared State und können nur ihren eigenen State verändern.

=== Vorteile

- *Nebenläufigkeit:* Actors können unabhängig voneinander ausgeführt
  werden.
- *Isolation:* Jeder Actor verwaltet seinen eigenen Zustand. Klassische shared State Race Conditions treten so nicht mehr auf.
- *Skalierbarkeit:* Actors können auf mehrere Prozessorkerne oder
  Rechner verteilt werden.
- *Fehlertoleranz:* Fehler einzelner Actors können isoliert behandelt
  werden.

=== Nachteile

- *Komplexität:* Die asynchrone Kommunikation erschwert das
  Nachvollziehen von Programmabläufen.
- *Debugging:* Fehler können aufgrund der nicht deterministischen
  Ausführungsreihenfolge schwierig zu reproduzieren sein.
- *Nachrichtenreihenfolge:* Eine globale Reihenfolge aller Nachrichten
  ist nicht garantiert.
- *Überlastung:* Mailboxen können anwachsen, wenn Nachrichten schneller
  eintreffen, als sie verarbeitet werden.
- *Konsistenz:* Die Koordination von Zuständen über mehrere Actors
  hinweg kann anspruchsvoll sein.

=== Actor Model in Elixir

```elixir
pid = spawn(fn ->
  receive do
    {:hello, name} -> IO.puts("Hello #{name}")
  end
end)

send(pid, {:hello, "World"})
```

Die wichtigsten Sprachkonstrukte sind:

- `spawn`: Erzeugt einen neuen Prozess und gibt die Prozess-ID zurück. Im Gegensatz zu Betriebssystemprozessen sind Elixir-Prozesse sehr leichtgewichtig, sodass Hunderttausende Prozesse gleichzeitig existieren können.
- `send`: Sendet eine Nachricht asynchron.
- `receive`: Verarbeitet Nachrichten mittels Pattern Matching.
- `self`: Liefert die eigene Prozess-ID.

Das OTP-Framework erweitert dieses Modell durch standardisierte
Abstraktionen:

- *GenServer:* Nachrichtenverarbeitung und Zustandsverwaltung.
- *Supervisor:* Überwachung und Neustart von Prozessen.
- *Agent:* Einfache Verwaltung eines isolierten Zustands.


== Abgrenzung zu Erlang

Elixir basiert auf der Erlang Virtual Machine (BEAM) und teilt viele grundlegende Eigenschaften mit Erlang.
Beide Sprachen sind funktional, dynamisch typisiert und auf nebenläufige, fehlertolerante und verteilte Systeme ausgelegt.

#table(
  columns: 3,
  align: left,
  inset: 8pt,
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { luma(230) },
  table.header([*Eigenschaft*], [*Elixir*], [*Erlang*]),
  [Veröffentlichung], [2012], [1986 (Entwicklungsbeginn)],
  [Syntax], [Ruby-inspiriert], [Prolog-inspiriert],
  [Metaprogrammierung], [Makros], [Parse Transforms],
  [Build-Tool], [Mix], [Rebar3],
  [Paketverwaltung], [Hex], [Hex],
  [Pipe-Operator], [✅], [❌],
)

Elixir bietet eine modernere Syntax sowie zusätzliche Sprachkonstrukte wie den Pipe-Operator und Makros, welche die Entwicklung und Lesbarkeit von Anwendungen erleichtern können.

Da beide Sprachen auf der BEAM laufen, sind sie vollständig interoperabel. Elixir kann Erlang-Module und deren Funktionen direkt aufrufen.

Elixir ist somit kein Ersatz für Erlang, sondern eine alternative Sprache innerhalb desselben Ökosystems, welche dessen bewährte Infrastruktur und das OTP-Framework nutzt.

== Comprehensions und `into`-Option

Comprehensions in Elixir sind Syntactic Sugar für Operationen wie
`Enum.map`, `Enum.filter` und `Enum.flat_map`. Sie werden eager ausgewertet
und sammeln ihre Ergebnisse standardmässig in einer Liste.

```elixir
for n <- 1..6, rem(n, 2) == 0, do: n * n
# [4, 16, 36]
```

Der Generator `n <- 1..6` bindet jede Zahl an `n`. Der Filter
`rem(n, 2) == 0` lässt nur gerade Zahlen durch.
Anschliessend wird im do Block das Quadrat der Zahl berechnet.

Comprehensions unterstützen weitere Möglichkeiten:
- Mehrere Generatoren: Verschachtelte Iterationen, ähnlich wie `Enum.flat_map`.
- Mehrere Filter und Pattern Matching in Generatoren.
- `into:` Sammelt Ergebnisse in anderen Datenstrukturen, z. B. Maps oder Bitstrings.
- `uniq: true` Entfernt doppelte Ergebnisse.
- `reduce:` Fasst Ergebnisse mithilfe eines Akkumulators zusammen, ähnlich wie `Enum.reduce`.

Mit `into: %{}` und einem Tupel `{schlüssel, wert}` als Ergebnis
lassen sich beispielsweise die Quadrate in einer Map sammeln:

```elixir
for n <- 1..6, rem(n, 2) == 0, into: %{} do: {n, n * n}
# %{2 => 4, 4 => 16, 6 => 36}
```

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
Variablen können neu gebunden werden. Mit `^` wird gegen
den bestehenden Wert verglichen.

```elixir
x = 1
^x = 2                    # MatchError, entspricht 1 = 2
{y, ^x} = {2, 1}          # y = 2
{y, ^x} = {2, 2}          # MatchError
```

=== Beispielcode
File: `example_code/scripts/pattern_matching.exs`

== Enumerables and Streams <enum>

=== Enumerables
Das Enum-Modul bietet eine Vielzahl von Funktionen zum Transformieren, Sortieren, Gruppieren, Filtern und Abrufen von Elementen aus Enumerables. Alle Funktinen sind *eager*. Die meisten Funktiono erwarten ein enumberable und returnen eine list.

Beispiel enumerables: maps, lists, ranges (z.B. `1..10`)

Beispiel Funktionen: map, filter, sum

```elixir
1..5
|> Enum.map(&(&1 * 2))            # [2, 4, 6, 8, 10]
|> Enum.filter(&(&1 > 4))         # [6, 8, 10]
|> Enum.sum()                     # 24
```

=== Streams
Als Alternative zum Modul Enum bietet Elixir das Modul Stream für *lazy* Operationen. Streams ist selber auch ein Enumerable. Viele Funktionen wie map und filter gibt es auch in Stream.

```elixir
1..5
|> Stream.map(&(&1 * 2))
|> Stream.filter(&(&1 > 4))
|> Enum.sum()                     # 24
```

=== Beispielcode
File: `example_code/scripts/enumerables_streams.exs`

=== Async mit `Task.async_stream`
Jedes Element wird parallel in einem eigenen Prozess verarbeitet.

```elixir
1..5
|> Task.async_stream(fn x -> Process.sleep(1000); x * 2 end)
|> Enum.map(fn {:ok, wert} -> wert end)   # [2, 4, 6, 8, 10]
```

== Macros and Quotes
Macros laufen beim Kompilieren, bekommen Code als Eingabe und geben neuen Code zurück. Dieser neue Code wird im Programm ausgeführt. Gemäss Elixir Dokumentation soll die Macros-Programmierung nur als letzte Möglichkeit gewählt werden.

In Elixir sind viele Funktionen in Elixir geschrieben und oft auch als Macros. Das bedeutet, dass Entwickler:innen die Sprache an ihre Domäne anpassen können.

Elixir übersetzt intern jeden Code in eine interne Baumstruktur. Ein Funktionsaufruf wird zu einem Tupel mit drei Elementen (es gibt Ausnahmen, die hier nicht weiter beschrieben werden).

```ex
{:sum, [], [1, 2, 3]}
#  │     │      └── die Argumente
#  │     └── Metadaten (z. B. Zeilennummer), hier leer
#  └── der Funktionsname als Atom
```

=== Quote und unquote

Quote und unquote sind die Grundlage für Macros. Quoting liefert die interne Struktur eines Stück Elixir Codes. Mit unquoting kann man einen Wert in gequoteten Code einsetzen. In Quote wird nichts ausgewertet, mit unquote sagt man quasi "nimm den Wert".

=== Beispielcode
File: `example_code/scripts/macros.exs`





