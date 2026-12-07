#pagebreak()
= Fokuspunkte
// Hauptteil: Die Sprache vorstellen (eure 3 bis 7 Fokuspunkte, inkl. Verweise auf euren Demo-Code)

== Actor Model <actor>

Das Actor Model ist ein Programmiermodel für nebenläufige und verteilte Systeme.
Das System besteht dabei aus unabhängigen Actors, welche nur mittels Messages miteinander kommunizieren.
Die Messages werden asynchron abgearbeitet, Absender müssen also nicht auf die Verarbeitung warten.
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

- *Komplexität und Debugging:* Asynchrone Kommunikation und
  nicht deterministische Ausführungsreihenfolgen erschweren
  das Nachvollziehen und Reproduzieren von Fehlern.
- *Überlastung:* Mailboxen können bei zu vielen Nachrichten anwachsen.
- *Konsistenz:* Die Koordination von Zuständen über mehrere
  Actors hinweg kann anspruchsvoll sein.

=== Actor Model in Elixir

Das Beispiel der Live-Abstimmung zeigt das Actor Model in Elixir sowie die Interoperabilität mit Erlang.
Die Demo lässt sich im Ordner `example_code` mit `mix run scripts/live_abstimmung.exs` starten.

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

#pagebreak()
== Abgrenzung zu Erlang

Elixir basiert auf der Erlang Virtual Machine (BEAM) und teilt viele grundlegende Eigenschaften mit Erlang.
Beide Sprachen sind funktional, dynamisch typisiert und auf nebenläufige, fehlertolerante und verteilte Systeme ausgelegt.

#table(
  columns: 3,
  align: left,
  inset: 4pt,
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { luma(230) },
  table.header([*Eigenschaft*], [*Elixir*], [*Erlang*]),
  [Entwicklungsbeginn], [2011], [1986],
  [Syntax], [Ruby-inspiriert], [Prolog-inspiriert],
  [Metaprogrammierung], [Makros], [Parse Transforms],
  [Build-Tool], [Mix], [Rebar3],
  [Paketverwaltung], [Hex], [Hex],
  [Pipe-Operator], [✅], [❌],
)

Elixir bietet eine modernere Syntax sowie zusätzliche Sprachkonstrukte
wie den Pipe-Operator und Makros.

Beide Sprachen sind interoperabel. Elixir kann Erlang-Module direkt
nutzen und profitiert dadurch von dessen bewährtem Ökosystem
und dem OTP-Framework.

== Comprehensions und `into`-Option

Comprehensions kombinieren Operationen wie `Enum.map`,
`Enum.filter` und `Enum.flat_map`. Sie werden eager ausgewertet
und liefern standardmässig eine Liste.

```elixir
for n <- 1..6, rem(n, 2) == 0, do: n * n
# [4, 16, 36]
```

Der Generator `n <- 1..6` bindet jede Zahl an `n`. Der Filter
`rem(n, 2) == 0` lässt nur gerade Zahlen durch.
Anschliessend wird im do Block das Quadrat der Zahl berechnet.

Comprehensions unterstützen weitere Möglichkeiten:
- Mehrere Generatoren, Filter und Pattern Matching.
- `into:` Sammelt Ergebnisse in anderen Datenstrukturen.
- `uniq: true`: Entfernt Duplikate.
- `reduce:` Aggregiert Ergebnisse mittels Akkumulator.

Mit `into: %{}` und einem Tupel `{schlüssel, wert}` als Ergebnis
lassen sich beispielsweise die Quadrate in einer Map sammeln:

```elixir
for n <- 1..6, rem(n, 2) == 0, into: %{} do: {n, n * n}
# %{2 => 4, 4 => 16, 6 => 36}
```

#pagebreak()
== Pattern Matching <patternMatching>
In Elixir ist `=` der Match-Operator. Eine Variable kann nur auf der linken Seite von `=` gebunden werden.
Für das pattern matching wird kein switch wie in java benötigt. Klauseln werden von oben anch unten abgearbeitet. Im Skript unter `example_code/scripts/pattern_matching.exs` kann das pattern matching anhand eines Bestellbeispiels nachvollzogen werden.

== Enumerables and Streams <enum>

Das Enum-Modul bietet eine Vielzahl von Funktionen zum Transformieren, Sortieren, Gruppieren, Filtern und Abrufen von Elementen aus Enumerables. Alle Funktinen sind *eager*. Die meisten Funktionen erwarten ein enumberable und returnen eine list.

- Beispiel Enumerables: maps, lists, ranges (z.B. `1..10`)
- Beispiel Funktionen: map, filter, sum

Als Alternative zum Modul Enum bietet Elixir das Modul Stream für *lazy* Operationen. Streams ist selber auch ein Enumerable. Viele Funktionen wie map und filter gibt es auch in Stream.

Im Skript `example_code/scripts/enumerables_streams.exs` sind Enumerables und Streams abgebildet. 

Asynchrone Tasks können mit `Task.async_stream` ausgeführt werden. 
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
Im Script `example_code/scripts/macros.exs`





