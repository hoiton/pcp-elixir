# Elixir

## Elixir installieren
Elixir kann gemäss folgender Anleitung installiert werden: [Install Elixir](https://elixir-lang.org/install/)

Getestet wurde mit Elixir 1.20.5 und Erlang/OTP 29.

# Wöchentliche Übungen
Elixir Shell starten (in `example_code` Ordner):
```shell
iex(.bat) -S mix
```

Einzelne Übungen ausführen:
```shell
iex> Clojure1.aufgabe2a()
iex> Clojure1.aufgabe2b()
...
iex> Clojure2.filter_even([1, 2, 3, 4])
iex> Clojure2.filter([1, 2, 3, 4, 5, 6], fn x -> x > 3 end)
```

# Elixir-Demo zur Live-Abstimmung (Actor Model/Erlang interoperabilität)

Ein Elixir-Prozess zählt drei Stimmen. Eine davon wird in Elixir abgegeben, zwei über ein Erlang-Modul. Anschliessend zeigt die Demo alle Stimmen und filtert die Sprachen mit mindestens zwei Stimmen.

## Starten

- **VS Code:** Erweiterung `ElixirLS` installieren. Unter *Run and Debug* die Konfiguration **Fokuspunkte – Live-Abstimmung** auswählen und ausführen. Die Ausgabe erscheint in der Debugkonsole.
- **Terminal:** Im Ordner `example_code` den Befehl `mix run demo.exs` ausführen.
