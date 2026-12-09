// ─── Hinweisbox ───
// Verwendung: #note(title: [Pipe-Operator])[Text ... ```ex code```]
#let note(title: none, accent: rgb("#8847b9"), body) = {
  block(
    width: 100%,
    inset: (left: 12pt, right: 10pt, y: 10pt),
    radius: (right: 4pt),
    fill: accent.lighten(92%),
    stroke: (left: 3pt + accent),
    breakable: false,
  )[
    #if title != none {
      text(fill: accent, weight: "bold")[Hinweis: #title]
      v(0.3em)
    }
    #body
  ]
}

#let doku(
  title: [Titel],
  subtitle: [Untertitel],
  authors: ("Autor",),
  date: datetime.today().display("[day padding:zero]. [month repr:short]. [year repr:full]"),
  accent: rgb("#8847b9"),
  logo: none,
  toc: true,
  body,
) = {
  // ─── Dokument-Setup ───
  set document(title: title, author: authors)
  set text(lang: "de", size: 11pt)
  set par(justify: true)
  set heading(numbering: "1.1")

  show heading: set text(fill: accent)
  show heading.where(level: 1): it => {
    v(1em)
    it
    v(-0.6em)
    line(length: 100%, stroke: 0.5pt + accent)
    v(0.4em)
  }
  show link: set text(fill: accent)
  show raw.where(block: true): block.with(
    fill: luma(245),
    inset: 8pt,
    radius: 4pt,
    width: 100%,
  )

  // ─── Titelseite ───
  page(margin: 2.5cm)[
    #v(1fr)

    #if logo != none [
      #align(left, logo)
      #v(1.5em)
    ]

    #block(fill: accent, width: 100%, inset: 1.5em, radius: 4pt)[
      #set text(fill: white)
      #text(size: 28pt, weight: "bold", title)
      #v(0.2em)
      #text(size: 16pt, subtitle)
    ]
    #v(1.5em)
    #text(size: 12pt, authors.join(", "))
    #v(0.3em)
    #text(size: 12pt, fill: gray, date)
    #v(2fr)
  ]

  // ─── Inhaltsseiten ───
  set page(
    margin: (x: 2.5cm, y: 3cm),
    header: context {
      set text(size: 9pt, fill: gray)
      title
      h(1fr)
      subtitle
      v(-0.5em)
      line(length: 100%, stroke: 0.5pt + accent)
    },
    footer: context {
      set text(size: 9pt, fill: gray)
      authors.join(", ")
      h(1fr)
      counter(page).display("1 / 1", both: true)
    },
  )
  counter(page).update(1)

  // if toc {
  //  outline(title: [Inhaltsverzeichnis], indent: auto)
  //  pagebreak()
  // }

  body
}