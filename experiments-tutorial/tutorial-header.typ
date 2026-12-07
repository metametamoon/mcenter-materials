#let pc = counter("problem")
#let problem(cnt)  = {
  pc.step()
  context pc.display()
  cnt
}

#let template(doc) = [
  #set text(font: "New Computer Modern")
  #doc
]