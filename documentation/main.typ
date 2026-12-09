#import "theme.typ": *

#show: doku.with(
  title: [PCP - Teamarbeit],
  subtitle: [HSLU, Herbstsemester 2026],
  authors: ("Laura Grüter", "Tim Scheiber"),
  accent: rgb("#8847b9"),
  logo: image("../assets/elixir.svg", width: 10cm),
  toc: true,
)

#include "kapitel/01-einleitung.typ"
#include "kapitel/02-hauptteil.typ"
#include "kapitel/03-fazit.typ"
