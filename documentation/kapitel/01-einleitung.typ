= Einleitung

Elixir ist eine funktionale Programmiersprache, die von José Valim
entwickelt und 2014 in Version 1.0 veröffentlicht wurde. Ziel ist
die Entwicklung skalierbarer, fehlertoleranter und wartbarer
Anwendungen bei gleichzeitig hoher Entwicklerproduktivität.

Elixir basiert auf der Erlang Virtual Machine (BEAM), deren Entwicklung 1992 begann.
Damit profitiert die vergleichsweise junge Sprache Elixir von einer jahrzehntelang erprobten Laufzeitumgebung für skalierbare, nebenläufige und fehlertolerante Systeme.

== Überblick

#table(
  columns: (auto, 1fr),
  inset: 8pt,
  stroke: none,
  fill: (_, y) => if calc.odd(y) { rgb("#8847b9").lighten(90%) },
  align: (left + top, left),

  [*Typenmodell*],
  [stark, dynamisch: Typen werden zur Laufzeit geprüft, aber nicht umgewandelt. Seit 1.20 graduelle
    Typprüfung zur Kompilierzeit],

  [*Programmiermodell*],
  [funktional, aber nicht rein \
    • Seiteneffekte wie `IO.puts` erlaubt \
    • Actor Model für Nebenläufigkeit],

  [*Programmablauf*], [Kompiliert zu Bytecode, läuft auf der BEAM (Erlang VM)],

  [*Entscheidungen*],
  [• Pattern Matching @patternMatching \
    • keine Schleifen, aber Rekursion oder `Enum` @enum],

  [*Datenstrukturen*], [Listen · Tupel · Maps · Keyword-Listen · Structs],

  [*Nebenläufigkeit*],
  [Actor Model mit leichtgewichtigen, isolierten
    Prozessen @actor],

  [*Fehlertoleranz*],
  [Überwachung und automatischer Neustart
    fehlgeschlagener Prozesse durch Supervisoren],
)

#v(1em)
#block(
  width: 100%,
  inset: 12pt,
  radius: 6pt,
  fill: rgb("#8847b9").lighten(90%),
  stroke: (left: 4pt + rgb("#8847b9")),
)[
  #text(weight: "bold", fill: rgb("#8847b9"))[🎬 Filmfigur: Die Minions]
  #v(0.3em)
  Tausende kleine, unabhängige Helfer, die nur durch Rufen miteinander reden.
  Ein einzelner Minion kann nicht sehr stark, durch die schiere Anzahl werden sie aber extrem Leistungsfähig.
  Fällt einer um, macht der Rest weiter.
  #v(0.3em)
  #text(size: 0.9em, style: "italic")[→ Elixir-Prozesse im Actor Model @actor]
]
