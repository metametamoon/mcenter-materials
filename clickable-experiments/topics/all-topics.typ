#import "../topic-lib.typ": topic-from-module
#import "sparrow.typ" as sparrow
#import "inequalities.typ" as ineq

#let all-topics = (
  topic-from-module("sparrow", [Sparrow lemmas], sparrow),
  topic-from-module("ineq", [Classical inequalities], ineq),
)
