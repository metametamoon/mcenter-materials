#let team-block(team) = [
  #underline[_Команда:_] _#team.name _
  #for (i, p) in team.people.enumerate() [
    \ #(i + 1). #p
  ]
]

#let signatures(jury) = {
  let blank = line(length: 100%, stroke: 0.5pt)
  let caption(body) = pad(top: 2pt, align(center, text(size: 6pt, body)))
  let captains-count = 2
  let row-pair(i) = {
    let first = i == 0
    let has-jury = i < jury.len()
    let has-captain = i < captains-count
    (
      if first [Жюри:] else [],
      if has-jury { jury.at(i) } else [],
      if has-jury { blank } else [],
      [],
      if first [Капитаны:] else [],
      ..if has-captain { (blank, [/], blank) } else { ([],) * 3 },
      ..([],) * 5,
      ..if has-captain { (caption[Фамилия Имя], [], caption[подпись]) } else { ([],) * 3 },
    )
  }
  let pairs = calc.max(jury.len(), captains-count)
  grid(
    columns: (auto, auto, 1fr, 1em, auto, 1fr, auto, 1fr),
    rows: (auto, auto) + (2.5em, auto) * (pairs - 1),
    column-gutter: 6pt,
    align: (x, y) => if calc.even(y) { left + bottom } else { top },
    ..range(pairs).map(row-pair).flatten(),
  )
}

#let render-call(call) = {
  let m = call.match(regex("^(\|<-|->\||<-|->)\s*(.*)$"))
  if m == none { return call }
  let (kind, number) = m.captures
  let wall-left = box(stroke: (left: 0.8pt), inset: (left: 1pt), stack(spacing: 1pt, $arrow.l.long$, $arrow.r.long$))
  let wall-right = box(stroke: (right: 0.8pt), inset: (right: 1pt), stack(spacing: 1pt, $arrow.r.long$, $arrow.l.long$))
  let arrows = (
    "<-": $arrow.l.long$,
    "->": $arrow.r.long$,
    "|<-": wall-left,
    "->|": wall-right,
  ).at(kind)
  set text(top-edge: "bounds", bottom-edge: "bounds")
  stack(spacing: 3pt, align(center, arrows), align(center, number))
}

#let generate-mboy-output(
  title: "ПРОТОКОЛ МАТЕМАТИЧЕСКОГО БОЯ",
  subtitle: [],
  left-team: none,
  right-team: none,
  calls: (),
  captains-task: [],
  captains-winner: "",
  jury: (),
  min-rows: 10,
) = {
  set page(paper: "a4", margin: 1.5cm)
  set text(lang: "ru", size: 10pt)

  align(center)[
    #text(size: 16pt, title) \
    #text(weight: "bold", size: 12pt, subtitle)
  ]
  v(0.5em)

  grid(
    columns: (1fr, 1fr),
    team-block(left-team), team-block(right-team),
  )

  [Конкурс капитанов (текст задачи): #captains-task]
  v(1em)
  [Победил капитан команды #captains-winner]
  v(0.5em)

  align(center, text(weight: "bold", size: 12pt)[Ход боя])

  let parse-score(score) = score.split(":").map(s => int(s.trim()))
  let parse-reprs(reprs) = {
    let colon = reprs.position(":")
    if colon == none { return (reprs.trim(), "") }
    (reprs.slice(0, colon).trim(), reprs.slice(colon + 1).trim())
  }
  let row(c) = {
    let (l, r) = parse-score(c.score)
    let (l-repr, r-repr) = parse-reprs(c.reprs)
    (
      c.time,
      l-repr,
      str(l),
      render-call(c.call),
      str(r),
      r-repr,
      str(12 - l - r),
    )
  }
  let empty-rows = calc.max(0, min-rows - calls.len())
  let cells = calls.map(row).flatten() + ([],) * 7 * empty-rows

  let scores = calls.map(c => parse-score(c.score))
  let l-total = scores.map(s => s.at(0)).sum(default: 0)
  let r-total = scores.map(s => s.at(1)).sum(default: 0)
  let open-cell(body, ..args) = table.cell(stroke: (left: none, right: none, bottom: none), ..args, body)

  table(
    columns: (1fr, 4.5fr, 1fr, 1fr, 1fr, 4.5fr, 1fr),
    rows: (auto,) + (3em,) * (calls.len() + empty-rows + 1),
    align: center + horizon,
    [Время], [Докладчик/оппонент], [Баллы], [Вызов], [Баллы], [Докладчик/оппонент], [Жюри],
    ..cells,
    open-cell[],
    open-cell(align: right)[*Итоговый результат:*],
    str(l-total),
    open-cell[],
    str(r-total),
    open-cell(colspan: 2)[],
  )
  v(1em)

  signatures(jury)
}
