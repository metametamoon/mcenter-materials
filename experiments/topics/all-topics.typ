#import "../topic-lib.typ": topic-from-module
#import "sparrow.typ": sparrow
#import "inequalities.typ" as inequality-problems

#let ineq = topic-from-module("ineq", [Classical inequalities], inequality-problems)

#let all-topics = (sparrow, ineq)
