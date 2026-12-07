#import "../topic-lib.typ": topic

#let sparrow = topic("sparrow", [Sparrow lemmas], (
  basic: [
    Let $M$ be the midpoint of arc $B C$ of the circumcircle of triangle $A B C$, and $I$ its incenter.
    Prove that $M B = M I = M C$.
  ],
  excenter: [
    Let $I_A$ be the $A$-excenter of triangle $A B C$ and $M$ as above.
    Prove that $M I_A = M I$.
  ],
  converse: [
    Point $X$ on the bisector of angle $A$ satisfies $M X = M B$.
    Prove that $X$ is either the incenter or the $A$-excenter.
  ],
  tangent-length: [
    Prove that $A I dot I M = 2 R r$.
  ],
))
