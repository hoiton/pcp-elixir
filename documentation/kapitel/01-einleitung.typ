= Einleitung
// Falls interessant/relevant kurze Infos zu Vision, Geschichte & Verbreitung

== Überblick

#table(
  columns: (auto, 1fr),
  inset: 8pt,
  stroke: none,
  fill: (_, y) => if calc.odd(y) { rgb("#8847b9").lighten(90%) },
  align: (left + top, left),

  [*Typenmodell*], [stark, dynamisch: Typen werden zur Laufzeit geprüft, aber nicht umgewandelt],

  [*Programmiermodell*],
  [funktional, aber nicht rein \
    • Seiteneffekte wie `IO.puts` erlaubt \
    • Actor Model für Nebenläufigkeit],

  [*Programmablauf*], [Kompiliert zu Bytecode, läuft auf der BEAM (Erlang VM)],

  [*Entscheidungen*],
  [• Pattern Matching @patternMatching \
    • keine Schleifen, aber Rekursion oder `Enum` @enum],

  [*Datenstrukturen*], [Listen · Tupel · Maps · Keyword-Listen · Structs],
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
  Fällt einer um, macht der Rest weiter.
  #v(0.3em)
  #text(size: 0.9em, style: "italic")[→ Elixir-Prozesse im Actor Model @actor]
]

== Hot code reload???
