// The manual's profile fonts (Swiss 721, Suisse BP Serif) are licensed, so it
// nominates Arial for headings and Times New Roman for body text in documents.
// Neither is on every machine, so each gets a metric-compatible fallback.
#let uio-sans = ("Arial", "Helvetica", "Liberation Sans", "DejaVu Sans")
#let uio-serif = ("Times New Roman", "Liberation Serif", "DejaVu Serif")

#let luminance(c) = {
  let r = c.components().at(0) / 100%
  let g = c.components().at(1) / 100%
  let b = c.components().at(2) / 100%
  let linearize(v) = if v <= 0.03928 { v / 12.92 } else {
    calc.pow((v + 0.055) / 1.055, 2.4)
  }
  0.2126 * linearize(r) + 0.7152 * linearize(g) + 0.0722 * linearize(b)
}

#let contrast-ratio(c1, c2) = {
  let l1 = calc.max(luminance(c1), luminance(c2))
  let l2 = calc.min(luminance(c1), luminance(c2))
  (l1 + 0.05) / (l2 + 0.05)
}

#let ensure-contrast(fg, bg, min-ratio: 4.5) = {
  if contrast-ratio(fg, bg) >= min-ratio { fg } else if luminance(bg) > 0.5 {
    fg.darken(40%)
  } else { fg.lighten(40%) }
}

#let uiothemes(
  title: none,
  subtitle: none,
  authors: none,
  date: none,
  abstract: none,
  logo-vertical-path: none,
  logo-horizontal-path: none,
  primary: rgb("#dd0000"),
  accent: rgb("#dd0000"),
  dark: rgb("#000000"),
  light: rgb("#b2b3b7"),
  surface: rgb("#ffffff"),
  title-page: true,
  doc,
) = {
  set text(font: uio-serif, size: 11pt, fill: dark)
  set par(justify: false, leading: 0.72em)

  show heading: set text(font: uio-sans, weight: 700)
  show heading.where(level: 1): it => {
    block(below: 0.6em)[
      #text(size: 17pt, fill: dark, it.body)
      #v(-0.45em)
      #line(length: 100%, stroke: 2pt + accent)
    ]
  }
  show heading.where(level: 2): set text(size: 13pt, fill: dark)
  show heading.where(level: 3): set text(size: 11.5pt, fill: primary)

  show link: set text(fill: primary)
  show raw.where(block: false): set text(fill: rgb("#b60000"), font: "Menlo")

  show quote: it => block(
    width: 100%,
    inset: (left: 1.1em, rest: 0.8em),
    fill: light.lighten(78%),
    stroke: (left: 4pt + accent),
    it.body,
  )

  set table(
    stroke: 0.5pt + light,
    inset: 7pt,
    fill: (_, y) => {
      if y == 0 { dark } else if calc.odd(y) { light.lighten(82%) }
    },
  )
  show table.cell.where(y: 0): set text(
    fill: ensure-contrast(surface, dark),
    weight: 600,
  )

  set page(
    paper: "a4",
    margin: (top: 3cm, bottom: 2.5cm, x: 2.5cm),
    header: context {
      if counter(page).get().first() > 1 {
        grid(
          columns: (auto, 1fr),
          column-gutter: 12pt,
          align: (left + horizon, right + horizon),
          if logo-horizontal-path != none {
            // the official SVG carries the brand's clear space inside its
            // canvas, so the box is ~3x the height of the artwork
            image(logo-horizontal-path, height: 34pt)
          },
          text(size: 8pt, fill: luma(90), if title != none { title }),
        )
        v(3pt)
        line(length: 100%, stroke: 0.5pt + light)
      }
    },
    footer: context {
      if counter(page).get().first() > 1 {
        line(length: 100%, stroke: 0.5pt + light)
        v(3pt)
        align(
          right,
          text(
            size: 8pt,
            fill: luma(90),
            counter(page).display("1 / 1", both: true),
          ),
        )
      }
    },
    // The UiO profile marks the cover with a solid black band rather than a
    // coloured panel; the red rule under it carries the accent.
    background: context {
      if counter(page).get().first() == 1 and title-page {
        place(top, rect(width: 100%, height: 3.2cm, fill: dark))
        place(top, dy: 3.2cm, rect(width: 100%, height: 5pt, fill: accent))
      }
    },
  )

  if title-page {
    v(3.6cm)
    if logo-vertical-path != none {
      image(logo-vertical-path, width: 32%)
      v(1.4cm)
    }
    if title != none {
      text(font: uio-sans, size: 26pt, weight: 700, fill: dark, title)
      v(0.2cm)
    }
    if subtitle != none {
      text(font: uio-sans, size: 14pt, weight: 400, fill: primary, subtitle)
      v(0.4cm)
    }
    line(length: 35%, stroke: 2pt + accent)
    v(0.5cm)
    if authors != none {
      for a in authors {
        text(size: 10pt, fill: dark, a.name)
        linebreak()
      }
      v(0.2cm)
    }
    if date != none {
      text(size: 9pt, fill: luma(90), date)
    }
    if abstract != none {
      v(1.2cm)
      block(
        width: 100%,
        inset: (left: 1.1em, rest: 0.9em),
        fill: light.lighten(78%),
        stroke: (left: 4pt + accent),
        abstract,
      )
    }
    pagebreak()
  }

  doc
}
