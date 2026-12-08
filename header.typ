// Общая преамбула для задачных листков.
// Использование:
//   #import "header.typ": *
//   #show: conf

#let conf(doc) = {
  set page(paper: "a4", margin: (x: 1.5cm, y: 1.5cm))
  set text(font: "New Computer Modern", size: 12pt, lang: "ru")
  set par(leading: 0.55em, spacing: 0.55em, first-line-indent: (amount: 1.8em, all: false), justify: true)
  show heading: set block(above: 1.4em, below: 1em)
  show math.equation: it => {
    show str(sym.lt.eq): sym.lt.eq.slant
    show str(sym.gt.eq): sym.gt.eq.slant
    it
  }
  doc
}

#let problem-counter = counter("problem")
#let show-problem-comments = state("show-problem-comments", true)
#let problem-label = context strong(
  str(problem-counter.get().first()) + ".",
)
#let problem-comment(comment) = context {
  if show-problem-comments.get() and comment != none {
    linebreak()
    strong[(rem: #comment)]
  }
}

#let problem(body, resolved: none, comment: none) = {
  assert(comment == none or type(comment) == content, message: "problem comment must be content")
  block(width: 100%, below: 8pt)[
    #set par(first-line-indent: 0em)
    #if resolved == none {
      [#problem-label #body#problem-comment(comment)]
    } else {
      set text(fill: luma(128))
      [#problem-label #text(fill: black, weight: "bold")[#resolved] #body #problem-comment(comment)]
    }
  ]
  problem-counter.step()
}

#let note(body) = {
  block(width: 100%, below: 8pt)[#strong[Примечание.] #emph(body)]
}

#let divider(stroke: 1.5pt, above: 5pt, below: 5pt) = block(
  width: 100%,
  above: above,
  below: below,
  line(length: 100%, stroke: stroke),
)

#let kratno = math.class("relation", math.dots.v)
#let nekratno = math.class("relation", math.cancel(math.dots.v))

#let todo(body) = {
  strong(text(rgb(255, 0, 0), [TODO #body]))
}