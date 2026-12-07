#import "../header.typ": conf, note, divider

#let collection-mode = state("collection-mode", false)

#let sheet-conf(doc) = context {
  if collection-mode.get() { doc } else { conf(doc) }
}

#let sheet-number = state("sheet-number", none)
#let problem-counter = counter("sheet-problem")

#let topic(id, title, problems) = (id: id, title: title, problems: problems)

#let topic-from-module(id, title, module) = topic(
  id,
  title,
  dictionary(module).pairs().filter(((key, value)) => type(value) == content).to-dict(),
)

#let sheet(number, title: none, body) = {
  sheet-number.update(number)
  problem-counter.update(0)
  align(center, heading(level: 1)[Sheet #number#if title != none [. #title]])
  body
}

#let problem(body) = {
  problem-counter.step()
  block(width: 100%, below: 8pt)[
    #set par(first-line-indent: 0em)
    #context strong[#problem-counter.display().]
    #body
  ]
}

#let problem-from(topic, key) = {
  assert(
    key in topic.problems,
    message: "topic `" + topic.id + "` has no problem `" + key + "`",
  )
  problem(topic.problems.at(key))
  context [#metadata((
    topic: topic.id,
    key: key,
    sheet: sheet-number.get(),
    number: problem-counter.get().first(),
  )) <topic-use>]
}

#let cross-out(body) = layout(size => {
  let height = measure(body, width: size.width).height
  block(width: 100%, {
    set text(fill: luma(130))
    body
    place(top + left, line(start: (0pt, 0pt), end: (size.width, height), stroke: 0.7pt + red))
    place(top + left, line(start: (0pt, height), end: (size.width, 0pt), stroke: 0.7pt + red))
  })
})

#let format-use(use) = link(
  use.location,
  if use.sheet == none { str(use.number) } else { str(use.sheet) + "." + str(use.number) },
)

#let find-topic-uses(topic) = {
  let marks = query(<topic-use>).filter(m => m.value.topic == topic.id)
  marks.map(m => m.value + (location: m.location()))
}

#let topic-entry(number, key, body, uses) = block(width: 100%, below: 8pt, breakable: false)[
  #set par(first-line-indent: 0em)
  #strong[#number.] #text(fill: blue, raw(key))
  #if uses.len() > 0 [ #h(1fr) #strong[used in: #uses.map(format-use).join(", ")]]
  #if uses.len() > 0 { cross-out(body) } else { body }
]

#let topic-status(topic) = context {
  let uses = find-topic-uses(topic)
  let used-keys = uses.map(u => u.key)
  let done = topic.problems.keys().filter(k => k in used-keys).len()
  heading(level: 2)[#topic.title (#done / #topic.problems.len())]
  for (index, (key, body)) in topic.problems.pairs().enumerate() {
    topic-entry(index + 1, key, body, uses.filter(u => u.key == key))
  }
}
