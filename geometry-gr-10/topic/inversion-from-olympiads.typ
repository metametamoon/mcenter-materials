#import "../../header.typ": *
#show: conf

// Use the supplied problem macro without the empty comment column.
#set text(lang: "en")
#problem-counter.update(1)
#problem-display-style.update("regular")
#show-problem-comments.update(false)

#let sourced-problem(source, statement-url, solution-url, body, solution-label: "Official solution") = {
  problem([
    #strong(source) #h(0.6em)
    #text(size: 9pt, fill: rgb("#235a86"))[
      #link(statement-url)[Statement] · #link(solution-url)[#solution-label]
    ]
    #linebreak()
    #body
  ])
}

#align(center)[
  #text(size: 18pt, weight: "bold")[Inversion — Olympiad problems]
  #linebreak()
  #text(size: 10pt, fill: luma(90))[Contest problems and additional practice]
]

#set par(first-line-indent: 0em)
The statements below are English restatements of the linked contest problems. The source and problem number precede each statement; the links lead to the problem paper or the statement in its solution booklet, and to the relevant solution or remark. No proofs are printed here.

== EGMO

#sourced-problem("EGMO 2013 · Problem 5",
  "https://www.egmo.org/egmos/egmo2/solutions.pdf#page=14",
  "https://www.egmo.org/egmos/egmo2/solutions.pdf#page=18")[
  A circle $omega$ touches sides $A C$ and $B C$ of triangle $A B C$ and is internally tangent to its circumcircle $Omega$ at $P$. A line parallel to $A B$ cuts the interior of the triangle and touches $omega$ at $Q$. Establish $angle A C P = angle Q C B$.
]

#sourced-problem("EGMO 2016 · Problem 4",
  "https://www.egmo.org/egmos/egmo5/solutions.pdf#page=5",
  "https://www.egmo.org/egmos/egmo5/solutions.pdf#page=5")[
  Circles $omega_1$ and $omega_2$ have the same radius and two distinct common points $X_1$ and $X_2$. A third circle $omega$ has external contact with $omega_1$ at $T_1$ and internal contact with $omega_2$ at $T_2$. Show that the intersection of $X_1 T_1$ and $X_2 T_2$ belongs to $omega$.
]

#sourced-problem("EGMO 2018 · Problem 5",
  "https://www.egmo.org/egmos/egmo7/solutions.pdf#page=8",
  "https://www.egmo.org/egmos/egmo7/solutions.pdf#page=9")[
  Write $Gamma$ for the circumcircle of triangle $A B C$. A circle $Omega$ touches the segment $A B$ and also touches $Gamma$ at a point on the $C$-side of line $A B$. The bisector of angle $B C A$ cuts $Omega$ at distinct points $P,Q$. Show that $angle A B P = angle Q B C$.
]

#sourced-problem("EGMO 2019 · Problem 3",
  "https://www.egmo.org/egmos/egmo8/solutions-day1.pdf#page=8",
  "https://www.egmo.org/egmos/egmo8/solutions-day1.pdf#page=18")[
  In triangle $A B C$, assume $angle C A B > angle A B C$ and write $I$ for the incenter. Choose $D$ on segment $B C$ with $angle C A D = angle A B C$. The circle through $I$ tangent to $A C$ at $A$ intersects the circumcircle of $A B C$ again at $X$. Show that the bisectors of angles $D A B$ and $C X B$ intersect on line $B C$.
]

#sourced-problem("EGMO 2023 · Problem 6",
  "https://www.egmo.org/egmos/egmo12/solutions.pdf#page=23",
  "https://www.egmo.org/egmos/egmo12/solutions.pdf#page=28",
  solution-label: "Official solution remark")[
  For triangle $A B C$ with circumcircle $Omega$ and incenter $I$, let $S_b,S_c$ be the midpoints of the arcs $A C,A B$ not containing the remaining vertex, respectively. Let $N_a$ bisect the arc $B C$ containing $A$. The circle $omega_b$ touches $A B$ and has internal tangency to $Omega$ at $S_b$; the circle $omega_c$ touches $A C$ and has internal tangency to $Omega$ at $S_c$. Establish that line $I N_a$ meets the common chord line of $omega_b,omega_c$ on $Omega$.
]

#sourced-problem("EGMO 2024 · Problem 2",
  "https://www.egmo.org/egmos/egmo13/solutions.pdf#page=6",
  "https://www.egmo.org/egmos/egmo13/solutions.pdf#page=10")[
  Triangle $A B C$ has $A C > A B$, circumcircle $Omega$ and incenter $I$. Its incircle contacts $B C,C A,A B$ at $D,E,F$, respectively. Pick $X$ on minor arc $D F$ and $Y$ on minor arc $D E$ of the incircle, with $angle B X D = angle D Y C$. Let $K$ be the intersection of lines $X Y$ and $B C$. The tangent from $K$ to $Omega$ touches it at $T$, on the same side of $B C$ as $A$. Prove that $T D$ and $A I$ intersect on $Omega$.
]

#sourced-problem("EGMO 2025 · Problem 3",
  "https://www.egmo.org/egmos/egmo14/solutions.pdf#page=6",
  "https://www.egmo.org/egmos/egmo14/solutions.pdf#page=11",
  solution-label: "Official solution 5")[
  In an acute triangle $A B C$, let $D,E$ trisect segment $B C$ in the order $B,D,E,C$. Denote the midpoints of $A D,A E$ by $M,N$, and the orthocenter of triangle $A D E$ by $H$. Points $P,Q$ on lines $B M,C N$, respectively, satisfy that $D,H,M,P$ lie on a circle and $E,H,N,Q$ lie on a circle. Establish the concyclicity of $P,Q,N,M$.
]

#sourced-problem("EGMO 2026 · Problem 5",
  "https://www.egmo.org/egmos/egmo15/solutions.pdf#page=17",
  "https://www.egmo.org/egmos/egmo15/solutions.pdf#page=22",
  solution-label: "Official solution, Claim 2")[
  An acute triangle $A B C$ with $A C>A B$ has circumcircle $omega$ and circumcenter $O$. Its tangents at $B,C$ intersect at $K$. The circle $(A B K)$ cuts line $B C$ again at $Z != B$. Set $L$ to be the midpoint of $K Z$, and $X$ to be the crossing of $K Z$ with $A B$. Choose $V$ on $(A B L)$ on the $A$-side of $B C$ with $O V$ perpendicular to $K Z$. Prove that $L V$ is perpendicular to $C X$.
]

== IMO

#sourced-problem("IMO 2010 · Problem 2",
  "https://www.imo-official.org/assets/documents/problems/2010/2010_eng.pdf#page=1",
  "https://www.imo-official.org/assets/documents/problems/2010/IMO2010SL.pdf#page=54",
  solution-label: "Official solution comment")[
  Let $I$ be the incenter of triangle $A B C$ with circumcircle $Gamma$. Line $A I$ cuts $Gamma$ again at $D$. Take $E$ on arc $B D C$ and $F$ on side $B C$ so that $angle B A F = angle C A E < (angle B A C)/2$. With $G$ the midpoint of $I F$, prove that the intersection of $D G$ and $E I$ belongs to $Gamma$.
]

#sourced-problem("IMO 2019 · Problem 6",
  "https://www.imo-official.org/assets/documents/problems/2019/2019_eng.pdf#page=2",
  "https://www.imo-official.org/assets/documents/problems/2019/IMO2019SL.pdf#page=75",
  solution-label: "Official solution comment")[
  An acute triangle $A B C$ satisfies $A B != A C$. Its incircle $omega$, centered at $I$, touches $B C,C A,A B$ at $D,E,F$, respectively. Through $D$ draw the perpendicular to $E F$; its other intersection with $omega$ is $R$. Let $P$ be the second point where $A R$ cuts $omega$, and $Q$ the second common point of $(P C E)$ and $(P B F)$. Prove that the intersection of $D I$ and $P Q$ lies on the perpendicular to $A I$ through $A$.
]

#sourced-problem("IMO 2021 · Problem 3",
  "https://www.imo-official.org/assets/documents/problems/2021/2021_eng.pdf#page=1",
  "https://www.imo-official.org/assets/documents/problems/2021/IMO2021SL.pdf#page=60")[
  In an acute triangle $A B C$ with $A B>A C$, choose an interior point $D$ on the bisector of angle $B A C$. Points $E$ on $A C$ and $F$ on $A B$ satisfy $angle A D E=angle B C D$ and $angle F D A=angle D B C$. Choose $X$ on line $A C$ with $C X=B X$. Denote the circumcenters of $A D C$ and $E X D$ by $O_1,O_2$. Show that $B C$, $E F$ and $O_1 O_2$ pass through one point.
]

== APMO

#sourced-problem("APMO 1991 · Problem 5",
  "https://www.apmo-official.org/static/solutions/apmo1991_sol.pdf#page=7",
  "https://www.apmo-official.org/static/solutions/apmo1991_sol.pdf#page=7")[
  Two tangent circles are given, together with a point $P$ on their common tangent perpendicular to the line of centers. Using only straightedge and compass, construct every circle through $P$ tangent to both given circles.
]

#sourced-problem("APMO 1994 · Problem 4",
  "https://www.apmo-official.org/static/solutions/apmo1994_sol.pdf#page=4",
  "https://www.apmo-official.org/static/solutions/apmo1994_sol.pdf#page=4")[
  Can an infinite planar point set be chosen with all pairwise distances rational and with no collinear triple?
]

#sourced-problem("APMO 1999 · Problem 5",
  "https://apmo-official.org/static/solutions/apmo1999_sol.pdf",
  "https://apmo-official.org/static/solutions/apmo1999_sol.pdf#page=9",
  solution-label: "Official alternative lemma proof")[
  Let $S$ consist of $2n+1$ planar points, no three collinear and no four concyclic. Call a circle good when its boundary contains exactly three points of $S$, its interior contains $n-1$, and its exterior contains the other $n-1$. Show that the number of good circles and $n$ have equal parity.
]

== USAMO and USEMO

#sourced-problem("USAMO 2007 · Problem 6",
  "https://olimpicos.net/files/usamo/USAMO_2007_Q1-6.pdf#page=2",
  "https://olimpicos.net/files/usamo/USAMO_2007_S1-6.pdf#page=7")[
  Triangle $A B C$ is acute, with incircle $omega$, circumcircle $Omega$ and circumradius $R$. Let $omega_A$ touch $Omega$ internally at $A$ and $omega$ externally. Let $Omega_A$ touch $Omega$ internally at $A$ and $omega$ internally. Their respective centers are $P_A,Q_A$; define $P_B,Q_B,P_C,Q_C$ by cyclic permutation. Establish
  $ 8 P_A Q_A dot.op P_B Q_B dot.op P_C Q_C <= R^3, $
  with equality precisely for an equilateral triangle.
]

#sourced-problem("USAMO 2008 · Problem 2",
  "https://olimpicos.net/files/usamo/USAMO_2008_Q1-6.pdf#page=1",
  "https://olimpicos.net/files/usamo/USAMO_2008_S1-6.pdf#page=4")[
  Let $A B C$ be acute and scalene, and let $M,N,P$ bisect sides $B C,C A,A B$, respectively. On ray $A M$, let $D,E$ lie on the perpendicular bisectors of $A B,A C$, respectively. Lines $B D$ and $C E$ meet at an interior point $F$ of the triangle. Establish that $A,N,F,P$ are concyclic.
]

#sourced-problem("USEMO 2020 · Problem 3",
  "https://web.evanchen.cc/exams/report-usemo-2020.pdf#page=11",
  "https://web.evanchen.cc/exams/report-usemo-2020.pdf#page=15")[
  For an acute triangle $A B C$ with circumcenter $O$ and orthocenter $H$, let $N$ be the midpoint of $O H$. Form a triangle using the circumcircle tangents at $B$ and $C$ and the perpendicular to $A N$ through $H$. Call its circumcircle $omega_A$, and define $omega_B,omega_C$ cyclically. Prove that the pairwise common chord lines of these three circles concur on $O H$.
]

#sourced-problem("USEMO 2021 · Problem 4",
  "https://web.evanchen.cc/exams/report-usemo-2021.pdf#page=13",
  "https://web.evanchen.cc/exams/report-usemo-2021.pdf#page=14")[
  Let $omega$ be the circumcircle of triangle $A B C$. Reflect $A$ in $B$ to obtain $X$. The line $C X$ crosses $omega$ again at $D$. Put $E$ at the intersection of $B D$ with $A C$, and $F$ at the intersection of $A D$ with $B C$. Let $M,N$ be the midpoints of $A B,A C$. Is it possible for line $E F$ to intersect circle $(A M N)$?
]

#sourced-problem("USEMO 2023 · Problem 4",
  "https://web.evanchen.cc/exams/report-usemo-2023.pdf#page=15",
  "https://web.evanchen.cc/exams/report-usemo-2023.pdf#page=17")[
  Triangle $A B C$ is acute with orthocenter $H$. Choose $A_1,B_1,C_1$ in the interiors of $B C,C A,A B$ so that $H$ is also the orthocenter of $A_1 B_1 C_1$. Define $A_2$ as the intersection of $A H$ with $B_1 C_1$, $B_2$ as the intersection of $B H$ with $C_1 A_1$, and $C_2$ as the intersection of $C H$ with $A_1 B_1$. Establish that $H$ is the orthocenter of $A_2 B_2 C_2$.
]

#sourced-problem("USEMO 2024 · Problem 3",
  "https://web.evanchen.cc/exams/report-usemo-2024.pdf#page=11",
  "https://web.evanchen.cc/exams/report-usemo-2024.pdf#page=15")[
  In an acute triangle $A B C$ with incenter $I$, take distinct points $P,Q$ on the circumcircle satisfying $angle A P I=angle A Q I=45 degree$. Let $S$ be the intersection of $P Q$ with $B C$ and $H$ the foot of the altitude from $A$. Establish $angle A H I=angle I S H$.
]

#sourced-problem("USEMO 2024 · Problem 5",
  "https://web.evanchen.cc/exams/report-usemo-2024.pdf#page=19",
  "https://web.evanchen.cc/exams/report-usemo-2024.pdf#page=20")[
  In a scalene triangle $A B C$, the incircle contacts sides $B C,C A,A B$ at $D,E,F$. Let $G$ be the crossing of $B E$ and $C F$. Show that some point $X$ on $(E F G)$ satisfies both: circles $(B C X)$ and $(E F G)$ are tangent, and $angle B G C = angle B X C + angle E D F$.
]

== Sharygin Geometry Olympiad

#sourced-problem("Sharygin 2014 · Final, Grade 9, Problem 4",
  "https://geometry.ru/olimp/2014/final_sol_e.pdf#page=6",
  "https://geometry.ru/olimp/2014/final_sol_e.pdf#page=6")[
  The orthocenter $H$ of triangle $A B C$ is on its incircle. Prove that the circles centered at $A,B,C$ with respective radii $A H,B H,C H$ possess a common tangent.
]

#sourced-problem("Sharygin 2022 · Final, Grade 10, Problem 2",
  "https://geometry.ru/olimp/2022/final_sol_eng_2022.pdf#page=17",
  "https://geometry.ru/olimp/2022/final_sol_eng_2022.pdf#page=17")[
  In a convex quadrilateral $A B C D$, let $E$ be the intersection of the common external tangents of circles $(A B C),(A C D)$, and let $F$ be the analogous intersection for $(A B D),(B C D)$. Assuming $F$ belongs to $A C$, show that $E$ belongs to $B D$.
]

#sourced-problem("Sharygin 2024 · Final, Grade 9, Problem 8",
  "https://geometry.ru/olimp/2024/2024_final_sol_eng.pdf",
  "https://geometry.ru/olimp/2024/2024_final_sol_eng.pdf")[
  Points $P,Q$ are isogonal conjugates relative to triangle $A B C$. Line $P Q$ cuts the circumcircle of $A B C$ at $X$. Reflect line $B C$ across $P Q$ and call its intersection with $A X$ point $E$. Establish the concyclicity of $A,P,Q,E$.
]

#sourced-problem("Sharygin 2024 · Final, Grade 10, Problem 4",
  "https://geometry.ru/olimp/2024/2024_final_sol_eng.pdf#page=21",
  "https://geometry.ru/olimp/2024/2024_final_sol_eng.pdf#page=21")[
  Let $I$ be the incenter of triangle $A B C$. Through $A$, draw parallels to $B I$ and $C I$; these meet the perpendicular bisector of $A I$ at $S,T$, respectively. Lines $B T$ and $C S$ meet at $Y$. Define $A'$ so that $B I C A'$ is a parallelogram. Show that the midpoint of $Y A'$ is on the excircle touching side $B C$.
]

#sourced-problem("Sharygin 2024 · Final, Grade 10, Problem 7",
  "https://geometry.ru/olimp/2024/2024_final_sol_eng.pdf#page=25",
  "https://geometry.ru/olimp/2024/2024_final_sol_eng.pdf#page=25")[
  Triangle $A B C$ has $angle B A C=60 degree$ and angle bisectors $A D,B E,C F$. Drop perpendiculars from $A$ to $E F$ and $B C$, with feet $P,Q$. The circle $(D E F)$ intersects $A D$ again at $R$. Establish that $P,Q,R$ are collinear.
]

#sourced-problem("Sharygin 2025 · Final, Grade 9, Problem 2",
  "https://geometry.ru/olimp/2025/2025_final_sol_eng.pdf#page=9",
  "https://geometry.ru/olimp/2025/2025_final_sol_eng.pdf#page=9")[
  A collection of marked planar points uses four colors. Every triple of marked points having three different colors is noncollinear. Each circle through such a triple contains exactly one marked point of the fourth color on its circumference. Must the marked points all belong to a single circle?
]

#sourced-problem("Sharygin 2025 · Correspondence round, Grades 9–11, Problem 14",
  "https://www.geometry.ru/olimp/2025/2025_zaoch_sol_eng.pdf#page=11",
  "https://www.geometry.ru/olimp/2025/2025_zaoch_sol_eng.pdf#page=11")[
  Let $D$ be an interior point of triangle $A B C$ on the bisector of angle $B$. Circles $omega_1,omega_2$ pass through $B$ and touch $A D,C D$ at $D$, respectively. They meet the circumcircle of $A B C$ again at $P,Q$, respectively. Prove that $(P Q D)$ and $(A C D)$ are tangent.
]

== British Mathematical Olympiad

#sourced-problem("BMO 2023 · Round 2, Problem 1",
  "https://ukmt.org.uk/wp-content/uploads/2023/08/BMO2-2023-Solutions.pdf#page=2",
  "https://ukmt.org.uk/wp-content/uploads/2023/08/BMO2-2023-Solutions.pdf#page=3",
  solution-label: "Official remark (no full inversion proof)")[
  In triangle $A B C$, the angle at $A$ is obtuse and the incenter is $I$. Circles $(A B I)$ and $(A C I)$ cut line $B C$ again at $X$ and $Y$, respectively. Let $P$ be the intersection of $A X$ with $B I$, and $Q$ that of $A Y$ with $C I$. Establish that $B,C,Q,P$ belong to one circle.
]

== Additional examples mentioned in the training sheets

These problems were individually identified in the recommended thematic resources. The linked inversion approaches are not verified as official contest solutions. The 1985 statement follows the standard notation ($K B N$ rather than the apparent $E B N$ misprint in the official PDF). For the Argentina selection problem, the linked material gives inversion hints rather than a full published proof.

#sourced-problem("IMO 1985 · Problem 5",
  "https://www.imo-official.org/assets/documents/problems/1985/1985_eng.pdf",
  "https://imomath.com/pcpdf/f1/f54.pdf#page=4",
  solution-label: "Training-sheet solution")[
  A circle centered at $O$ passes through vertices $A,C$ of triangle $A B C$ and cuts sides $A B,B C$ again at distinct points $K,N$, respectively. Circles $(A B C)$ and $(K B N)$ have two distinct common points $B,M$. Prove $angle O M B=90 degree$.
]

#sourced-problem("IMO 1996 · Problem 2",
  "https://www.imo-official.org/assets/documents/problems/1996/1996_eng.pdf#page=1",
  "https://imomath.com/pcpdf/f1/f54.pdf#page=2",
  solution-label: "Training-sheet solution")[
  An interior point $P$ of triangle $A B C$ satisfies
  $ angle A P B-angle A C B = angle A P C-angle A B C. $
  The incenters of triangles $A P B,A P C$ are $D,E$, respectively. Show that lines $A P,B D,C E$ concur.
]

#sourced-problem("USAMO 1993 · Problem 2",
  "https://olimpicos.net/files/usamo/USAMO_1993_Q1-5.pdf",
  "https://www.math.hkust.edu.hk/~makyli/190_2010Sp/190_LectNt-rev.pdf#page=62",
  solution-label: "Training-material inversion solution")[
  The diagonals of a convex quadrilateral $A B C D$ cross at right angles at $X$. Reflect $X$ across the four side lines. Show that the resulting four points are concyclic.
]

#sourced-problem("Argentina IMO Selection Test 2012 · Day 2, Problem 5",
  "https://www.oma.org.ar/enunciados/SELECCION%20IMO%202012.pdf#page=2",
  "https://azulfatal.github.io/inversion.pdf#page=9",
  solution-label: "Training-sheet inversion hints")[
  In an acute triangle $A B C$, let $M$ be the midpoint of $A B$, and $P,Q$ the feet of the altitudes from $A,B$, respectively. If $(B M P)$ touches side $A C$, show that $(A M Q)$ touches the extension of side $B C$.
]


#sourced-problem("IMO Shortlist 2015 · G4",
  "https://www.imo-official.org/assets/documents/problems/2015/IMO2015SL.pdf#page=49",
  "https://www.imo-official.org/assets/documents/problems/2015/IMO2015SL.pdf#page=50")[
  In acute triangle $A B C$, let $M$ be the midpoint of $A C$. A circle through $B,M$ intersects sides $A B,B C$ again at $P,Q$, respectively. Complete the parallelogram $B P T Q$. Assuming $T$ belongs to the circumcircle of $A B C$, find every possible value of $frac(B T, B M)$.
]

#sourced-problem("IMO Shortlist 2015 · G5",
  "https://www.imo-official.org/assets/documents/problems/2015/IMO2015SL.pdf#page=52",
  "https://www.imo-official.org/assets/documents/problems/2015/IMO2015SL.pdf#page=52")[
  Triangle $A B C$ satisfies $C A != C B$. Let $D,F,G$ be the midpoints of $A B,A C,B C$, respectively. A circle $Gamma$ through $C$ is tangent to $A B$ at $D$ and meets segments $A F,B G$ at $H,I$. Reflect $H$ in $F$ and $I$ in $G$ to obtain $H',I'$. Line $H'I'$ intersects $C D$ at $Q$ and $F G$ at $M$. Line $C M$ cuts $Gamma$ again at $P$. Prove $C Q=Q P$.
]

#sourced-problem("IMO Shortlist 2016 · G7",
  "https://www.imo-official.org/assets/documents/problems/2016/IMO2016SL.pdf#page=69",
  "https://www.imo-official.org/assets/documents/problems/2016/IMO2016SL.pdf#page=70")[
  In a nonequilateral triangle $A B C$, let $I$ and $I_A$ be the incenter and the $A$-excenter. Reflect $I_A$ in line $B C$ to obtain $J_A$, and reflect line $A J_A$ in line $A I$ to obtain $ell_A$. Define $I_B,J_B,ell_B$ cyclically, and let $P$ be the intersection of $ell_A$ with $ell_B$.

  (a) Show that $P$ is on $O I$, where $O$ is the circumcenter of $A B C$.

  (b) A tangent from $P$ to the incircle intersects the circumcircle at $X,Y$. Prove $angle X I Y=120 degree$.
]

#sourced-problem("IMO Shortlist 2019 · G6",
  "https://www.imo-official.org/assets/documents/problems/2019/IMO2019SL.pdf#page=71",
  "https://www.imo-official.org/assets/documents/problems/2019/IMO2019SL.pdf#page=73")[
  Let $I$ be the incenter of an acute triangle $A B C$, with incircle contacts $D,E,F$ on $B C,C A,A B$, respectively. The line $E F$ intersects the circumcircle at $P,Q$, with $F$ between $E$ and $P$. Establish $angle D P A + angle A Q D = angle Q I P$.
]

#sourced-problem("IMO Shortlist 2020 · G6",
  "https://www.imo-official.org/assets/documents/problems/2020/IMO2020SL.pdf#page=60",
  "https://www.imo-official.org/assets/documents/problems/2020/IMO2020SL.pdf#page=62")[
  An acute triangle $A B C$ with $A B<A C$ has incenter $I$ and $A$-excenter $I_A$. Its incircle touches $B C$ at $D$. Line $A D$ meets $B I_A$ at $E$ and $C I_A$ at $F$. Show that the circles $(A I D)$ and $(I_A E F)$ are tangent.
]

#sourced-problem("IMO Shortlist 2020 · G7",
  "https://www.imo-official.org/assets/documents/problems/2020/IMO2020SL.pdf#page=64",
  "https://www.imo-official.org/assets/documents/problems/2020/IMO2020SL.pdf#page=65",
  solution-label: "Official solution comment")[
  Pick $P$ on the circumcircle of an acute triangle $A B C$. Reflect $P$ in the three midlines parallel to $B C,C A,A B$, obtaining $D,E,F$, respectively. Write $omega_A,omega_B,omega_C$ for circles $(A D P),(B E P),(C F P)$. The perpendicular bisectors of $A D,B E,C F$ form a triangle; denote its circumcircle by $omega$. Prove that all four circles $omega_A,omega_B,omega_C,omega$ pass through a common point.
]

#sourced-problem("IMO Shortlist 2020 · G8",
  "https://www.imo-official.org/assets/documents/problems/2020/IMO2020SL.pdf#page=66",
  "https://www.imo-official.org/assets/documents/problems/2020/IMO2020SL.pdf#page=67")[
  An acute triangle $A B C$ has circumcircle $Gamma$ and incenter $I$. Circles $omega_B,omega_C$ pass through $B,C$, respectively, and touch one another at $I$. Circle $omega_B$ crosses the shorter arc $A B$ of $Gamma$ again at $P$ and segment $A B$ again at $M$. Similarly, $omega_C$ crosses the shorter arc $A C$ again at $Q$ and segment $A C$ again at $N$. Rays $P M,Q N$ meet at $X$; the tangents to $omega_B,omega_C$ at $B,C$ meet at $Y$. Establish that $A,X,Y$ lie on one line.
]

#sourced-problem("IMO Shortlist 2021 · G8",
  "https://www.imo-official.org/assets/documents/problems/2021/IMO2021SL.pdf#page=65",
  "https://www.imo-official.org/assets/documents/problems/2021/IMO2021SL.pdf#page=67")[
  Let $omega$ be the circumcircle of triangle $A B C$, and let $Omega_A$ be its excircle touching segment $B C$. Their common points are $X,Y$. Drop perpendiculars from $A$ onto the tangents to $Omega_A$ at $X,Y$, with feet $P,Q$, respectively. The tangent to $(A P X)$ at $P$ intersects the tangent to $(A Q Y)$ at $Q$ at point $R$. Establish that $A R$ is parallel to $B C$.
]

#sourced-problem("IMO Shortlist 2023 · G5",
  "https://www.imo-official.org/assets/documents/problems/2023/IMO2023SL.pdf#page=69",
  "https://www.imo-official.org/assets/documents/problems/2023/IMO2023SL.pdf#page=71")[
  Let $omega$ and $O$ be the circumcircle and circumcenter of acute triangle $A B C$. On $omega$ take $D != B$ and $E != C$ such that $B D$ is perpendicular to $A C$ and $C E$ is perpendicular to $A B$. Let $X$ be the crossing of $C O$ with $A B$ and $Y$ that of $B O$ with $A C$. Show that circles $(B X D)$ and $(C Y E)$ share a point on $A O$.
]

#sourced-problem("IMO Shortlist 2023 · G6",
  "https://www.imo-official.org/assets/documents/problems/2023/IMO2023SL.pdf#page=73",
  "https://www.imo-official.org/assets/documents/problems/2023/IMO2023SL.pdf#page=74")[
  In an acute triangle $A B C$ with circumcircle $omega$, a circle $Gamma$ has internal contact with $omega$ at $A$ and touches $B C$ at $D$. Lines $A B,A C$ cut $Gamma$ at $P,Q$, respectively, apart from $A$. Choose $M,N$ on $B C$ so that $B,C$ bisect $D M,D N$, respectively. Lines $M P,N Q$ meet at $K$ and intersect $Gamma$ again at $I,J$, respectively. Ray $K A$ has a second intersection $X != K$ with circle $(I J K)$. Prove $angle B X P = angle C X Q$.
]

#sourced-problem("IMO Shortlist 2024 · G7",
  "https://www.imo-official.org/assets/documents/problems/2024/IMO2024SL.pdf#page=82",
  "https://www.imo-official.org/assets/documents/problems/2024/IMO2024SL.pdf#page=84")[
  Triangle $A B C$ satisfies $A B < A C < B C$ and has incenter $I$. Let $M_A,M_B,M_C$ be the second points where $A I,B I,C I$ cross the circumcircle. Define $D$ as the intersection of $A I$ with $B C$, and $X$ as the intersection of $B M_C$ with $C M_B$. Circles $(X M_B M_C)$ and $(X B C)$ intersect again at $S != X$. Lines $B X,C X$ meet $(S X M_A)$ again at $P,Q$, respectively, both distinct from $X$. Show that the circumcenter of triangle $S I D$ belongs to line $P Q$.
]

== Additional example mentioned in a training sheet

#sourced-problem("IMO Shortlist 2003 · G4",
  "https://www.imomath.com/imocomp/sl03.pdf",
  "https://imomath.com/pcpdf/f1/f54.pdf#page=2",
  solution-label: "Training-sheet inversion solution")[
  Four distinct circles $Gamma_1,Gamma_2,Gamma_3,Gamma_4$ all pass through $P$. The pair $Gamma_1,Gamma_3$ and the pair $Gamma_2,Gamma_4$ are externally tangent at $P$. The respective second common points of the four successive pairs $(Gamma_1,Gamma_2)$, $(Gamma_2,Gamma_3)$, $(Gamma_3,Gamma_4)$ and $(Gamma_4,Gamma_1)$ are $A,B,C,D$, none equal to $P$. Show
  $ frac(A B dot.op B C, A D dot.op D C) = frac(P B^2, P D^2). $
]