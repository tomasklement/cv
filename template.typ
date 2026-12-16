// Reusable CV layout helpers.

#let accent = rgb("#1f4e79")

#let cv(
  name: "",
  title: "",
  contacts: (),
  lang: "en",
  doc-title: "CV",
  body,
) = {
  set document(title: name + " – " + doc-title, author: name)
  set page(paper: "a4", margin: (x: 1.8cm, y: 1.6cm))
  set text(font: ("Libertinus Serif", "New Computer Modern"), size: 10.5pt, lang: lang)
  set par(justify: true, leading: 0.6em)

  show heading.where(level: 1): it => {
    v(0.8em)
    text(fill: accent, size: 12pt, weight: "bold", upper(it.body))
    v(-0.6em)
    line(length: 100%, stroke: 0.6pt + accent)
    v(0.2em)
  }

  align(center)[
    #set par(justify: false)
    #text(size: 22pt, weight: "bold")[#name] \
    #if title != "" [#text(size: 12pt, fill: accent)[#title] \ ]
    #v(0.2em)
    #text(size: 9.5pt, hyphenate: false, contacts.join(h(0.6em) + "·" + h(0.6em)))
  ]

  body
}

// A dated entry, e.g. a job or a degree.
#let entry(title: "", org: "", location: "", date: "", body) = {
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    row-gutter: 0.4em,
    [*#title*#if org != "" [, #org]],
    align(right, text(fill: luma(90), date)),
    ..if location != "" { (text(style: "italic", fill: luma(90), location),) },
  )
  if body != none and body != [] {
    v(-0.2em)
    body
  }
  v(0.4em)
}
