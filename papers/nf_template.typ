// Shared IOP / Nuclear Fusion Typst Template

#let nf_paper(
  short_title: "",
  title: "",
  abstract: [],
  keywords: (),
  body,
) = {
  set document(title: title, author: ("Author One", "Author Two", "Author Three"))
  set page(
    paper: "a4",
    margin: (top: 20mm, bottom: 20mm, left: 19mm, right: 19mm),
    header: context {
      if counter(page).get().first() > 1 [
        #set text(size: 8.2pt, fill: luma(60))
        #grid(
          columns: (1fr, auto),
          align(left)[_Submitted to Nuclear Fusion_],
          align(right)[#short_title],
        )
        #v(-6pt)
        #line(length: 100%, stroke: 0.4pt + luma(140))
      ]
    },
    footer: context {
      set text(size: 8.5pt, fill: luma(50))
      align(center)[#counter(page).display("1")]
    },
  )

  set text(font: "New Computer Modern", size: 9.7pt, lang: "en")
  set par(
    justify: true,
    leading: 0.60em,
    spacing: 0.65em,
    first-line-indent: (amount: 1.35em, all: false),
  )

  set heading(numbering: "1.1")
  show heading: set text(font: "New Computer Modern", weight: "bold")
  show heading.where(level: 1): it => {
    v(1.1em, weak: true)
    block(above: 0.4em, below: 0.55em, sticky: true)[
      #set text(size: 11.5pt)
      #it
    ]
  }
  show heading.where(level: 2): it => {
    v(0.85em, weak: true)
    block(above: 0.3em, below: 0.45em, sticky: true)[
      #set text(size: 10.2pt)
      #it
    ]
  }
  show heading.where(level: 3): it => {
    v(0.65em, weak: true)
    block(above: 0.25em, below: 0.35em, sticky: true)[
      #set text(size: 9.7pt, style: "italic")
      #it
    ]
  }

  set math.equation(numbering: "(1)")
  show ref: it => {
    let eq = math.equation
    let el = it.element
    if el != none and el.func() == eq {
      link(el.location(), numbering(el.numbering, ..counter(eq).at(el.location())))
    } else {
      it
    }
  }

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set block(breakable: false)
  show figure.where(kind: image): set block(breakable: false)
  set figure.caption(separator: [. ])
  show figure.caption: it => {
    set text(size: 8.6pt)
    set par(justify: true, leading: 0.52em, first-line-indent: 0em)
    block(width: 98%)[
      #strong[#it.supplement #context it.counter.display(it.numbering)#it.separator]#it.body
    ]
  }

  // Title header
  align(left)[
    #text(size: 8.8pt, style: "italic", fill: luma(70))[Preprint submitted to _Nuclear Fusion_ (IOP Publishing format)]
    #v(0.45em)
    #text(size: 14.8pt, weight: "bold", hyphenate: false)[#title]
    #v(0.75em)
    #text(size: 10.2pt)[
      *Author One*#super[1,\*], *Author Two*#super[1,2], and *Author Three*#super[2]
    ]
    #v(0.35em)
    #set text(size: 8.6pt, fill: luma(45))
    #set par(leading: 0.48em, spacing: 0.28em, first-line-indent: 0em)
    #super[1] Affiliation Placeholder One, Department / Laboratory of Fusion Engineering, City Postcode, Country \
    #super[2] Affiliation Placeholder Two, School / Institute of Plasma Physics and High-Power Microwaves, City Postcode, Country \
    #super[\*] Author to whom any correspondence should be addressed. E-mail: #raw("corresponding.author@institution.edu")
  ]

  v(0.75em)
  line(length: 100%, stroke: 0.8pt + luma(60))
  v(0.45em)
  block(width: 100%, inset: (left: 4pt, right: 4pt))[
    #set text(size: 9.1pt)
    #set par(justify: true, leading: 0.56em, first-line-indent: 0em)
    *Abstract.* #abstract
    #v(0.45em)
    #text(size: 8.7pt)[*Keywords:* #keywords.join(", ")]
  ]
  v(0.45em)
  line(length: 100%, stroke: 0.8pt + luma(60))
  v(0.6em)

  body
}

#let nf_table(columns: auto, align: left, inset: (x: 4.5pt, y: 3.8pt), header, ..rows) = {
  set text(size: 8.1pt)
  set par(justify: false, leading: 0.45em, first-line-indent: 0em)
  table(
    columns: columns,
    align: align,
    inset: inset,
    stroke: none,
    table.hline(stroke: 1.0pt + black),
    table.header(..header.map(c => [*#c*])),
    table.hline(stroke: 0.55pt + black),
    ..rows.pos().flatten(),
    table.hline(stroke: 1.0pt + black),
  )
}

#let tnote(body) = {
  v(-4pt)
  align(left)[
    #set text(size: 7.7pt, fill: luma(55))
    #set par(justify: true, leading: 0.45em, first-line-indent: 0em)
    #body
  ]
}

#let nf_refs(items) = {
  set text(size: 8.3pt)
  set par(justify: true, leading: 0.48em, spacing: 0.38em, hanging-indent: 2.1em, first-line-indent: 0em)
  for (i, item) in items.enumerate() {
    [#box(width: 2.05em)[\[#{i + 1}\]] #item \ ]
  }
}
