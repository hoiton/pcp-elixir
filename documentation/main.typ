#import "theme.typ": *

#show: doku.with(
  title: [Elixir],
  subtitle: [PCP - Teamarbeit],
  authors: ("Tim Scheiber", "Laura Grüter"),
  accent: rgb("#8847b9"),
  toc: true,
)

#include "kapitel/01-einleitung.typ"
#include "kapitel/02-hauptteil.typ"
#include "kapitel/03-fazit.typ"
