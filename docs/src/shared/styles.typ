#let document-style(body) = {
  set page(paper: "a4", margin: (x: 22mm, y: 20mm))
  set text(size: 10pt)
  set par(leading: 0.65em)
  set heading(numbering: "1.")
  show heading: set block(below: 0.8em)
  show link: set text(fill: rgb("245775"))
  body
}
