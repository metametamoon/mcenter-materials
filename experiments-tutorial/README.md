# Topic problem series in Typst: a build-it-yourself tutorial

The goal is to build, from an empty folder, a small system of problem sheets that draw problems from named topic collections and report which topic problems have been used.
A finished reference implementation lives in `../experiments`; do not open it until you finish the tasks (or get stuck for good).

## Reading list

There is no up-front reading list.
Each task starts with the documentation you need for it, placed right before the first task where it becomes useful.
Read it before starting that task.

## Ground rules

- Work in this folder (`experiments-tutorial`).
- Compile with `typst compile --root .. <file>.typ` or keep `typst watch --root .. <file>.typ` running.
- You may import `../header.typ` and reuse anything from it, but do not modify it.
- Each task builds on the previous one; do not skip ahead.
- A task is done when every statement under "Done when" is true.

## Part 1. A single sheet

### Task 1. Numbered problems

Reading:
- Scripting reference: blocks, bindings, destructuring, closures, control flow, modules -- https://typst.app/docs/reference/scripting/
- Content: https://typst.app/docs/reference/foundations/content/
- Context -- the most important page here, read it twice: https://typst.app/docs/reference/context/
- Counters: https://typst.app/docs/reference/introspection/counter/
- Changelog of the release that introduced `context` (section "Context"), useful because older answers online use the pre-context API: https://typst.app/docs/changelog/0.11.0/
- Optional: community "Typst Examples Book", especially the chapters on states, counters and query: https://sitandr.github.io/typst-examples-book/book/

Write a library file with a `problem` function and a sheet file that uses it.

Done when:
- `#problem[...]` called three times in a sheet renders problems labelled `1.`, `2.`, `3.` in bold, followed by the problem text.
- You never pass a number to `problem` yourself.
- Inserting a new problem in the middle renumbers everything after it.

### Task 2. Document setup as one line

Reading:
- Set and show rules, including "everything show rules" (`#show: f`): https://typst.app/docs/reference/styling/
- Official tutorial, chapter on writing a template: https://typst.app/docs/tutorial/making-a-template/

Done when:
- The sheet file has exactly one line of setup (besides imports) that applies the page, font and paragraph settings from `../header.typ`.
- The rendered sheet looks like the other sheets in this repository.

### Task 3. Sheets with a number and a title

Reading:
- State: https://typst.app/docs/reference/introspection/state/

Add a `sheet` function that a sheet file applies to its whole body, right after the setup line from Task 2:

```typst
#show: sheet.with(2, title: [Incenters])
```

Done when:
- The sheet renders a centered heading `Sheet 2. Incenters`, or just `Sheet 2` when `title` is omitted.
- The sheet number is stored somewhere that later code can read: `#context` placed anywhere after the heading can print `2` without the number being passed to it.
- The sheet number is not a global variable you set by hand; it comes only from the `sheet.with(...)` line.

## Part 2. Topics as data

A topic is a named collection of problems kept outside the sheets.
Sheets pick problems from topics by key.

### Task 4. A topic as a dictionary

Reading:
- Arrays: https://typst.app/docs/reference/foundations/array/
- Dictionaries: https://typst.app/docs/reference/foundations/dictionary/
- Strings: https://typst.app/docs/reference/foundations/str/

Create `topics/sparrow.typ` that defines one value `sparrow` with:
- `id`: a string, for example `"sparrow"`, used in error messages and for matching later;
- `title`: content, for example `[Sparrow lemmas]`, used in headings;
- `problems`: at least four problems, each under a short key such as `basic` or `excenter`, kept in the order they are written.

Done when:
- `sparrow.id`, `sparrow.title` and `sparrow.problems` work as described above.
- A scratch file `scratch.typ` imports `sparrow` and prints every key followed by its problem text, in file order.

### Task 5. Using a topic problem in a sheet

Reading:
- Errors you raise yourself: https://typst.app/docs/reference/foundations/assert/ and https://typst.app/docs/reference/foundations/panic/

Add a function `problem-from(topic, key)`:

```typst
#problem-from(sparrow, "basic")
```

Done when:
- The call renders exactly like `#problem[...]` with the topic problem's text, and shares the same numbering.
- `#problem-from(sparrow, "basik")` stops compilation with a message containing both `sparrow` and `basik`.

### Task 6. A second topic format

Reading:
- Modules as values: https://typst.app/docs/reference/foundations/module/

Writing a topic as one big dictionary gets awkward.
Create `topics/inequalities.typ` in a simpler format: only top-level bindings, one per problem, the binding name being the key.

```typst
#let am-gm-two = [Prove that $a^2 + b^2 >= 2 a b$.]
#let nesbitt = [...]
```

Then write a function that turns such a file into a topic.

Done when:
- `topics/inequalities.typ` has no imports and no `topic(...)` wrapper.
- The converted value has the same `id` / `title` / `problems` shape as `sparrow`, with problems in file order.
- Adding `#let x = 5` or `#let f(a) = a` to the file does not add a problem.
- `problem-from` works with both topics unchanged.

### Task 7. One place listing all topics

Create `topics/all-topics.typ`.

Done when:
- It exports every topic by name (for example `sparrow`, `ineq`) and an array `all-topics` containing all of them.
- The conversion from Task 6 happens in this file, not in the sheets.
- Sheets import topics only from `topics/all-topics.typ`.

## Part 3. The collection

### Task 8. Second sheet and a collection file

Name the sheets `1.typ` and `2.typ`.
Create `all.typ` that puts both into one document with `#include`.

Done when:
- `1.typ` and `2.typ` each compile on their own and look as before.
- `all.typ` contains no sheet content, only imports, setup and the `#include` lines.
- In `all.typ`, the second sheet's problems start again from `1.`.

### Task 9. No page breaks

Reading:
- Page setup guide (pay attention to what happens when page settings change mid-document): https://typst.app/docs/guides/page-setup/

After Task 8, `all.typ` most likely starts each sheet on a new page.

Done when:
- In `all.typ`, the second sheet continues on the same page as the first (if it fits).
- Each sheet compiled on its own still has the page, font and paragraph settings from Task 2.
- The sheet files are identical in both cases: nothing is edited or commented out to switch between "alone" and "inside `all.typ`".
- You can explain in one sentence why the page break appeared.

## Part 4. Status of the topics

At the end of `all.typ` add a "Topic status" section: one block per topic in `all-topics`.
Each task below adds to this section.
Only problems added with `problem-from` count as used; the sheets' own `#problem[...]` are ignored.

### Task 10. Which keys were used

Reading:
- Metadata: https://typst.app/docs/reference/introspection/metadata/
- Query: https://typst.app/docs/reference/introspection/query/
- Labels: https://typst.app/docs/reference/foundations/label/

Done when:
- Each topic block shows the topic title and the keys used anywhere in the collection (any order, a topic with no used keys shows an empty list).
- Adding a `problem-from` call to a sheet makes its key appear, with no edits to `all.typ` or to topic files.
- Compiling `1.typ` alone shows no status section.

### Task 11. Where they were used

Reading:
- Locations: https://typst.app/docs/reference/introspection/location/

Done when:
- Next to each used key, the status shows where it was used as `sheet.problem`, for example `2.3` for the third problem of sheet 2.
- A key used in several places lists all of them, for example `1.3, 2.4`.
- The numbers stay correct after inserting a new problem earlier in a sheet.

### Task 12. Included versus not yet included

Done when:
- Each topic block has two groups, "Included" (used at least once) and "Not yet included" (never used).
- Both groups keep the topic's own order, not the order of use.
- Every entry in both groups shows its key and the full problem text.
- The topic heading shows `used / total`, for example `Sparrow lemmas (2 / 4)`, counting each key once even if it is used twice.

### Task 13. Clickable numbers

Reading:
- Links to locations: https://typst.app/docs/reference/model/link/

Done when:
- Clicking a `sheet.problem` number in the PDF jumps to that problem on its sheet.

### Task 14. Crossing out

Reading:
- Measure: https://typst.app/docs/reference/layout/measure/
- Layout (access to the available size): https://typst.app/docs/reference/layout/layout/
- Place: https://typst.app/docs/reference/layout/place/

`#strike` alone is not enough: it skips math.
Any visible marking over the whole text block is fine, for example an X drawn across it.

Done when:
- The text of every "Included" problem is visibly crossed out, math included.
- "Not yet included" problems are not crossed out.
- A crossed-out problem of two or more lines is covered over its full height, not just the first line.

## Part 5. Stretch goals

Pick any; they are independent.

Reading for Tasks 16 and 17:
- Compile-time inputs from the command line: https://typst.app/docs/reference/foundations/sys/

### Task 15. Status first

Done when:
- The status section is at the beginning of `all.typ`, before the sheets, and shows the same data as when it was at the end.

### Task 16. Duplicate policy

Done when:
- A key used more than once gets a visible warning mark next to it in the status.
- `typst compile --root .. --input strict=true all.typ` fails on a duplicate with a message naming the topic id, the key and both positions, for example `sparrow/basic used at 1.3 and 2.4`.
- Without the flag, duplicates still compile.

### Task 17. Draft mode

Done when:
- With `--input draft=true`, each `problem-from` problem on a sheet shows `topic-id/key` in small grey text next to it.
- Without the flag, sheets look exactly as before.

### Task 18. Global numbering

Done when:
- One line in `all.typ` switches all problem numbers to a single running number through the whole collection: on the sheets (`1.` to `N.`) and in the status (`7` instead of `2.3`).
- Removing that line restores `sheet.problem` numbering.
- Sheets compiled on their own are unaffected.

### Task 19. Unregistered topics

Done when:
- If a sheet uses a topic that is not in `all-topics`, compiling `all.typ` fails with an error naming that topic's id.
- Compiling that sheet on its own still works.

## After you finish

Compare your solution with `../experiments`.
For each difference, decide which version you prefer and why.
