#import "@preview/diatypst:0.7.1": slides

#let violett = rgb("#67378b")
// Für den PDF-Export die im SVG hinterlegten CSS-Ersatzfarben direkt verwenden.
#let logo = (
  read("../assets/elixir.svg").replace("var(--fill-0, white)", "white").replace("var(--fill-0, #B88CD9)", "#B88CD9")
)
#show: slides.with(
  title: pad(bottom: 0.9cm, image(bytes(logo), width: 8.5cm, alt: "Elixir")),
  footer-title: [Elixir],
  subtitle: [PCP-Teamprojekt, HS 2026],
  date: [10.12.2026],
  authors: ("Laura Grüter", "Tim Scheiber"),
  ratio: 16 / 9,
  title-color: violett,
  count: "number",
  toc: false,
)

#set document(title: [Elixir])
#set text(lang: "de")
#let demo(datei) = block(
  width: 100%,
  inset: 8pt,
  radius: 3pt,
  fill: rgb("#f2ebf6"),
)[#text(size: 0.85em, fill: violett)[Im Ordner `example_code`] #h(0.6em) #raw("mix run scripts/" + datei + ".exs")]

== Elixir im Überblick

#grid(
  columns: (1fr, 1fr),
  gutter: 1.4em,
  align: left + horizon,
  [
    - José Valim, Veröffentlichung 2014
    - Funktionale Sprache für nebenläufige Anwendungen
    - BEAM, gemeinsame Laufzeit mit Erlang
      - Elixir als moderne Alternative zu Erlang
    - Von Ruby inspirierte Syntax
  ],
  image(
    "../assets/elang_plus_ruby.jpg",
    width: 100%,
    alt: "Erlang als Elefant, Ruby als Pinguin und Elixir als Pinguin mit Elefantenkopf.",
  ),
)

== Die Minions und das Actor Model

#grid(
  columns: (1fr, 4cm),
  gutter: 1.4em,
  align: left + horizon,
  [
    Tausende kleine, unabhängige Helfer, die nur durch Rufen miteinander reden.

    Ein einzelner Minion ist nicht sehr stark, durch ihre schiere Anzahl werden sie aber extrem Leistungsfähig.

    Fällt einer um, macht der Rest weiter.
  ],
  image(
    "../assets/cursed_minion.jpg",
    width: 100%,
    alt: "Gelber Minion-Kuchen mit blauer Brille und einem breiten Grinsen.",
  ),
)

== Actor Model: Live-Abstimmung

Für die Stimmenzählung wird ein eigener Prozess (Actor) gestartet.

#grid(
  columns: (1fr, 1fr),
  gutter: 1.4em,
  [*Stimmabgabe*
    - 1 Nachricht aus Elixir
    - 2 über das Erlang-Modul `stimmzettel`
  ],
  [*Auszählung*
    - 1 Mailbox für alle Stimmen
    - Eigener Zähler im Abstimmungsprozess
  ],
)

*Stimmenstand* #h(0.4em) Elixir 2, Erlang 1

#demo("live_abstimmung")

#image(
  "../assets/minions-abstimmung.svg",
  width: 60%,
  alt: "Drei Minions geben Stimmen ab. Ein vierter Minion führt die Strichliste.",
)

== Macros
- Erweiterung der Sprache für eigene Domänen
- Nehmen Code (AST) entgegen und erzeugen neuen Code (AST) beim Kompilieren
- Basis vieler Sprachkonstrukte (`if`, `unless`, `def`, `defmodule`)
- Nur einsetzen, wenn normale Funktionen nicht ausreichen


#demo("macros")

== Technisches Team-Fazit

- Zuverlässige und langjährig erprobte BEAM
- Verständliche und entwicklerfreundliche Syntax
- Besonders für nebenläufige Systeme geeignet
- Actor Model mit leichtgewichtigen Prozessen
  - Skalierbarkeit und Fehlertoleranz
- Macros bieten Flexibilität, können aber
  die Lesbarkeit erschweren

== Persönliches Fazit: Laura

- Anfangs ungewohnte Syntax
- Einfach nach Verständnis der Grundlagen
- Viele Ähnlichkeiten zu Clojure
- Interessantes Konzept von Macros
- Praktischer Einsatz von Macros noch unklar

== Persönliches Fazit: Tim

- Verständliche Syntax und gute Lesbarkeit
- Ungewohnte Kombination aus Pattern Matching
  und vertrauter Funktionssyntax
- Besonders interessantes Actor Model
  - Einfache und nachvollziehbare Umsetzung
    von Nebenläufigkeit

#page(header: none, footer: none, margin: 0pt)[
  #align(center + horizon, image(
    "../assets/FRAGEN.jpg",
    width: 100%,
    height: 100%,
    fit: "contain",
    alt: "Minion mit erhobenen Armen und dem Text «Habt ihr noch Fragen?» und «Ende».",
  ))
]
