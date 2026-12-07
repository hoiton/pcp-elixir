# Elixir

## Elixir installieren
Elixir kann gemäss folgender Anleitung installiert werden: [Install Elixir](https://elixir-lang.org/install/)

Getestet wurde mit Elixir 1.20.5 und Erlang/OTP 29.

## Beispiele ausführen

Im Ordner `example_code` lassen sich die Übungen und Demos mit `mix run scripts/<dateiname>.exs` ausführen. Mix kompiliert die Module aus `lib/*.ex` und führt anschliessend das gewählte Skript aus.

```shell
mix run scripts/programmieruebungen_clj1.exs
mix run scripts/programmieruebungen_clj2.exs
mix run scripts/programmieruebungen_clj3.exs
mix run scripts/comprehensions.exs
mix run scripts/enumerables_streams.exs
mix run scripts/pattern_matching.exs
```

Für einzelne Funktionsaufrufe die Elixir-Shell im selben Ordner mit `iex -S mix` starten (in PowerShell mit `iex.bat -S mix`).

```elixir
iex> Clojure1.aufgabe_2a()
iex> Clojure1.aufgabe_2b()
iex> Clojure2.filter_even([1, 2, 3, 4])
iex> Clojure2.filter([1, 2, 3, 4, 5, 6], fn x -> x > 3 end)
```

# Elixir-Demo zur Live-Abstimmung (Actor Model/Erlang interoperabilität)

Ein Elixir-Prozess zählt drei Stimmen. Eine davon wird in Elixir abgegeben, zwei über ein Erlang-Modul. Anschliessend zeigt die Demo den Stimmenstand pro Sprache.

## Starten

- **VS Code:** Erweiterung `ElixirLS` installieren. Unter *Run and Debug* die Konfiguration **Fokuspunkte – Live-Abstimmung** auswählen und ausführen. Die Ausgabe erscheint in der Debugkonsole.
- **Terminal:** Im Ordner `example_code` den Befehl `mix run scripts/live_abstimmung.exs` ausführen.
