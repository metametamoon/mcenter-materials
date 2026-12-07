#import  "tutorial-header.typ": *

#show: template
#problem[
  The first problem
]

#problem[
  The second problem
]

#let star = state("star", 0)

#let compute(expr) = {
  star.update(old => eval(expr.replace("ё", str(old))))
  [new value is #context star.get()]
}

#compute("10")
#compute("ё + 10")
#compute("ё * 2")