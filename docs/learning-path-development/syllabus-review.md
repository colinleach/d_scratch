# Syllabus review

A review of the whole concept syllabus from a student's point of view, made on 2026-12-21 with the `review-syllabus` skill.
Like the roadmap, it is for maintainers, and is not shown on the Exercism website.

## Method

- **State reviewed**: commit `501a5b0`, with a clean working tree.
- **Scope**: all 41 concepts, 39 of them with an exercise, and the track's own files.
  Practice exercises were left out.
- **Student reviewers**: nine new agents, each with two to five concepts.
  They worked from a snapshot without `design.md`, attempted each exercise before opening its exemplar, and used only what the concept's prerequisites teach.
- **Structure reviewer**: one new agent, for the order, consistency, track files and readiness.
- **Checking**: every Must Fix finding below was reproduced, or read in the file, before it was included.
  Claims about the compiler that depend on its version were also run with DMD 2.113.1, in the test runner's image.
  Suggestions and Nits are the reviewers' own, and were not all checked again; those that were are marked *(confirmed)*.
- **Findings dropped**: none.
  One Must Fix became a Suggestion: the empty `FEATURES` table in `bin/check-prerequisites`, which is a maintainer's tool.

| Batch | Concepts |
| ----- | -------- |
| 1 | `basics`, `booleans`, `numbers`, `conditionals`, `strings` |
| 2 | `loops`, `switch-statements`, `chars`, `arrays`, `slices` |
| 3 | `functions`, `default-parameters`, `ufcs`, `enums`, `structs` |
| 4 | `overloading`, `operator-overloading`, `string-formatting`, `type-conversion`, `integer-types` |
| 5 | `bitwise-operations`, `recursion`, `associative-arrays`, `tuples`, `multi-dimensional-arrays` |
| 6 | `higher-order-functions`, `ranges`, `nullable`, `exceptions` |
| 7 | `classes`, `properties`, `inheritance`, `interfaces` |
| 8 | `templates`, `immutability`, `contracts`, `regular-expressions` |
| 9 | `randomness`, `dates-times`, `compile-time`, `pointers` |

## Summary

**The syllabus is sound, and close to ready, but should not be published yet.**
Its order suits a newcomer from Python, JavaScript or Java, its form is very even, and no exercise is broken: every exemplar passes in the real test runner.

The reviewers solved all 39 exercises, 34 of them on the first run.
The other five were `squeaky-clean`, `lasagna-master`, `exercism-matrix`, `boutique-bookkeeping` and `captains-log`, each stopped by a compile error that the docs do not prepare for.
The reviewers know D, so a real beginner will need more runs than this: read these numbers as "nothing blocks a solution", not as a measure of difficulty.

What stands in the way of a launch:

1. Six exercises need something that their prerequisites do not teach: `const` or `ref` parameters, arrays, `.dup` or `sort`.
2. In `hyperia-forex` and `treasure-chest`, the tests hide the student's own compile errors.
3. Three exercises have tests that miss the mistake that the task is about.
4. Eleven concepts' docs state something false about D or its library, mostly in `about.md`.
5. The shared test instructions describe a workflow that concept exercises do not have, six exercises have no icon, and two concepts have an empty introduction.

## Must Fix

### Not taught before it is needed

| Where | Problem | Fix | Confirmed by |
| ----- | ------- | --- | ------------ |
| `exceptions` / `calculator-conundrum`: `concepts/exceptions/introduction.md:59`, `instructions.md:53`, the `countedCalculate` stub | `ref`, `void` and `++` are taught in `functions` and `loops`, neither of which is up the chain | Add `functions` to the prerequisites | reading the introductions up the chain |
| `associative-arrays` / `gross-store`: `config.json:311-314` | Task 7 returns `string[]`, the introduction sorts an array, and the stub has `const` and `ref` parameters, but the prerequisites are only `loops` and `strings`. `design.md` says that `arrays` comes through them, which it does not | Replace `loops` with `functions`, which brings in `arrays` and `loops` | `config.json` and the roadmap |
| `multi-dimensional-arrays` / `exercism-matrix`: `introduction.md`, "Copying" | Four of the five functions take a `const int[][]`. Its rows are `const` too, so `result ~= row` does not compile, and nothing up the chain explains `const` | Add `functions` to the prerequisites, and an example to the introduction in which a row needs `.dup` | compiling it: "cannot append type `const(int[])` to type `int[][]`" |
| `type-conversion` / `lucky-numbers`, and `randomness` / `captains-log` | `const` parameters in the stubs, also without `functions` in the chain | Add `functions` to the prerequisites, or explain `const` in one sentence | the introductions |
| `randomness` / `captains-log`: `config.json:490-493`, `hints.md:26`, `exemplar.d:28,31` | Task 5 needs `.dup` and a slice of an array, which `slices` teaches | Add `slices` to the prerequisites | the introductions |
| `interfaces` / `remote-control-competition`: `concepts/interfaces/introduction.md:55` | Task 4 needs `sort` and a copy of an array. The introduction mentions sorting, but shows none, and `.dup` is not up the chain | Add an example with `scores.dup` and `sort` after the `Score` one, and say that `sort` changes its array | the introductions |
| `concepts/chars/introduction.md:54` | It says that `~=` works with all character types, but not that `string ~ dchar` does not compile, which a natural solution to `toKebabCase` hits | Say so, and that the way round it is to start with an empty string and use `~=`; the same at `about.md:58` | compiling it |

### Tests

| Where | Problem | Fix | Confirmed by |
| ----- | ------- | --- | ------------ |
| `treasure_chest.d:30-50` | The guards compile a whole call, so any mistake inside a finished template is reported as "Please write the countCopies function template", and the compiler's message is never shown | Test only the name: `enum countCopiesIsDeclared = __traits(compiles, __traits(identifier, countCopies));` | a misspelled name in the exemplar. With the fix, the compiler's error appears, and a missing template still gives the friendly message |
| `hyperia_forex.d:72,103,135`, and the later guards | The same, for `opBinary`, `opUnary` and `opOpAssign` | `__traits(hasMember, CurrencyAmount, "opUnary")`. Tasks 3 and 4 share `opBinary`, so there either reword the message to "... or correct it: it does not compile", or guard them together | a misspelled field in the exemplar's `opBinary`; the fix was not tried |
| `treasure_chest.d:128-129` | A `totalValue` without its constraint passes, although constraints are what the task teaches | Also assert that `totalValue(['a'])` does not compile, and mention characters at `instructions.md:43` | removing the constraint: it passes today, and fails with the new test, which the exemplar passes |
| `captains_log.d:167-187` | A die that never shows a 6 passes, which is the mistake that the introduction warns of | Check that every face from 1 to 6 comes up | `uniform(1, 6, ...)` in the exemplar passes |
| `safety-harness`: `instructions.md:45`, `exemplar.d:38` | `derate` takes an amount that is "not negative", but the exemplar has no contract for it, and nothing tests it | State it as an `in` contract in the instructions, add it to the exemplar, and test `derate(-1)` | the exemplar and the tests |

### False statements in the docs

| Where | What it says | What is true |
| ----- | ------------ | ------------ |
| `concepts/numbers/about.md:34` | `/` and `%` work the same in JavaScript | Only `%` does: `7 / 2` is 3.5 in JavaScript |
| `concepts/numbers/about.md:90` | A comparison with `nan` is never true | `!=` is always true |
| `concepts/numbers/about.md:122-123` | D refuses to convert to a smaller type | A `double` converts to a `float` without a cast |
| `concepts/arrays/about.md:28` | "the last index is `.length - 1`, which `$` stands for" reads as if `$` were the last index | `$` is the length |
| `concepts/default-parameters/about.md:43` | After a named argument, all the others must be named | An unnamed one goes to the next parameter |
| `concepts/default-parameters/about.md:25` | A default before a parameter without one can never be left out | It can, by naming the later argument: `f(1, c: 2)` compiles |
| `concepts/ufcs/introduction.md:5` | UFCS works with any function | It does not work with nested functions, which the student has just met |
| `concepts/ufcs/about.md:71-74` | A free function cannot use a type's private members | It can in the same module, as `concepts/classes/about.md` says |
| `concepts/overloading/about.md:105` | A name imported from two modules is a conflict | Only a call that functions from both modules fit is a conflict |
| `concepts/operator-overloading/about.md:75` | `!a` calls `opUnary` | It does not: the compiler asks for `opCast` to `bool`. Use `~a` as the example |
| `concepts/type-conversion/introduction.md:5-6`, `about.md:8-9` | D converts by itself only where nothing can be lost | An `int` also becomes a `uint`, and a `double` a `float` |
| `concepts/associative-arrays/about.md:120-123` | Keys that can change are copied | They are not: changing a struct key's array changed the stored key, and the entry was lost. An `int[]` key does not compile |
| `concepts/ranges/about.md:132-133` | A lazy range has no `.length` or index | The results of `map` and `iota` have both; that of `filter` has neither |
| `concepts/properties/about.md:102` | The standard library leaves out `@property` | It still uses it widely: 1837 mentions in the installed Phobos |
| `concepts/pointers/about.md:81` | All the alternatives to pointers are checked | A `null` class reference crashes with signal 11, as a pointer does |

All were confirmed by running code, except the first, fourth and fourteenth (JavaScript's rules, the sentence itself, and a search of Phobos).

### Track files

| Where | Problem | Fix |
| ----- | ------- | --- |
| `concepts/compile-time/introduction.md`, `concepts/pointers/introduction.md` | Only a heading | Write a short introduction for each |
| `concepts/structs/introduction.md:33-35` | A sentence ending in a colon is followed by an unrelated one about `string`, not by its example | Move the `string` sentence above the paragraph |
| `exercises/shared/.docs/tests.md:15-20` | Tells students to move `static if (all_tests_enabled)`, which no concept exercise has, and which practice exercises spell `allTestsEnabled` | Describe the two kinds of exercise separately |
| `docs/TESTS.md:6` | Says that a run prints a message for each failing test; it stops at the first | Correct it, and say that "Enable the next test" is for practice exercises |
| `docs/LEARNING.md:5` | "exercism assumes you already know the syntax" contradicts having a syllabus | Point newcomers to the concepts |
| Six exercises' `.meta/config.json` | No icon exists under their slug, and none has an `icon` field: `lillys-lasagna-leftovers`, `high-school-sweetheart`, `pipers-pie`, `boutique-bookkeeping`, `ellens-alien-game`, `safety-harness` | Add an `icon`. The structure reviewer found these in the source tracks: `lasagna`, `high-school-sweethearts`, `kitchen-calculator`, `boutique-inventory`, `character-study` and `last-will` |

The icons were checked against `assets.exercism.org`: the other 33 load.

## Themes

1. **`functions` is not up enough chains.**
   It teaches `const`, `ref` and `void`, but hangs off `arrays` alone, and five exercises use those without it.
   Making it a prerequisite of `exceptions`, `associative-arrays`, `multi-dimensional-arrays`, `type-conversion` and `randomness` settles most of the first table at once.
   It adds one exercise to those chains (plus `arrays` and `loops` where they are missing).
   Making `strings` a prerequisite of `functions` would also remove three passing explanations of `string`.
2. **Copying an array is needed more widely than it is taught.**
   `.dup` belongs to `slices`, but `captains-log` and `remote-control-competition` need it too.
   The alternative to adding `slices` to both is to teach `.dup` in `arrays`.
3. **Guards that hide errors.**
   `static if (__traits(compiles, <call>))` was a decision, so that students can write the declarations themselves, and it works where the guarded code is not a template.
   A template's body is compiled only when it is used, so there it hides the real error.
   Only `hyperia-forex` and `treasure-chest` guard templates.
   A milder form is a message that covers too much: in `wizards-and-warriors`, a class that lacks one method is reported as not written.
4. **Statements that are too absolute.**
   Most of the false statements use "never", "cannot", "all" or "any", and miss an exception that is particular to D.
   These `about.md` files have not had a `review-concept-docs` pass, apart from the one for `booleans`.
5. **Pieces taught, but not the combination that the exercise needs.**
   Examples are `foreach` with an index and `ref`, `cast` on a whole expression, `T[]` as a parameter, several `in` contracts, `regex` with an option, and a width with text.
   One line of code in each introduction would do.
6. **The likeliest mistake gives an unhelpful message.**
   A missing `null` check shows only `Program exited with code -11`, a missing check for zero only `-8`, and `get` on an empty `Nullable` a line in the library.
   The introductions could say what the student will see.
   `basics` could also say how to use the line number in an ordinary failure, which every later exercise depends on.
7. **Rules that the tests do not enforce.**
   Besides those in the Must Fix table: `squeaky-clean` (Greek capitals), `elyses-enchantments` (leaving the stack unchanged in task 7) and `wizards-and-warriors` (a wizard's damage to a vulnerable target).
8. **`static if` in instructions.**
   Eight exercises use the term, which their students have not met: `lillys-lasagna-leftovers`, `need-for-speed`, `wizards-and-warriors-2`, `ellens-alien-game`, `weighing-machine`, `wizards-and-warriors`, `remote-control-competition` and `treasure-chest`.
   "Until you have written them, the tests stop with a message such as ..." is enough.
9. **`!` with no explanation.**
   The roadmap says that concepts which need it before `templates` explain it in a sentence, but the introductions of `operator-overloading` (line 51) and `randomness` (line 17) do not.

## Findings by concept

**S** marks a Suggestion and **N** a Nit.
Must Fix findings are in the tables above, and are only named here.
Line numbers are in the concept's own files, or the exercise's, unless a path is given.

### `basics` / `lasagna`

**Ready.** Passed on run 1, with nothing left to guess.

- **S** `introduction.md:106`: say that the message gives the line of the `assert` that failed, and that the comment above it says what it tests.

### `booleans` / `annalyns-infiltration`

**Ready.** Passed on run 1. No findings.

### `numbers` / `currency-exchange`

**Minor fixes.** Passed on run 1. The exercise is sound; three false statements are in `about.md`.

- **S** `introduction.md:49-54`: show `cast` on an expression in parentheses, such as `cast(int) (length / 2)`, which this exercise and `cars-assemble` need.
- **S** `introduction.md:89-91`: explain the four-argument `isClose`, which the tests of three exercises use.
- **N** `about.md:20`: "An integer literal is an `int` if it fits" is true only of decimal ones; `0xFFFF_FFFF` is a `uint`.
- **N** `about.md:95-106`: `0.1 + 0.2 == 0.3` written with literals is `true`, which deserves a note.
- **N** `currency-exchange/.meta/config.json:19`: its icon is `hyperia-forex`, which is also the slug of another exercise here.

### `conditionals` / `cars-assemble`

**Ready.** Passed on run 1.

- **N** `about.md:6`: an `if` also accepts a number, which counts as true when it is not 0.

### `strings` / `log-levels`

**Minor fixes.** Passed on run 1.

- **S** `introduction.md:24`: say that a `char` is written in single quotes. In task 5, `shortLine[0] == 1` compiles and is silently false.
- **S** `hints.md:27`: "it can be a string" should say to write the number in double quotes, since `3 ~ ":x"` gives a control character.
- **N** `hints.md:32`: suggest `startsWith` for the first character.

### `loops` / `interest-is-interesting`

**Ready.** Passed on run 1.

- **S** `introduction.md:73`: show `break` and `continue` as code.
- **N** `interest_is_interesting.d:79`: the extra arguments of `isClose` are unexplained.

### `switch-statements` / `blackjack`

**Ready.** Passed on run 1.

- **S** `introduction.md:34`: point out that `case` and a colon are written on both sides of the `..`.
- **N** `introduction.md:58,77`: `day` is never declared.
- **N** `introduction.md:87`: `goto case;` could be left to `about.md`.

### `chars` / `squeaky-clean`

**Minor fixes.** Took 2 runs, because `"-" ~ toLower(c)` does not compile. Must Fix: joining a `string` and a `dchar`.

- **S** `squeaky_clean.d:136`: add `clean("aΩ") == "a-ω"`. The exemplar passes *(confirmed)*, and a solution that does the steps in the wrong order fails. Say in `instructions.md:65` that this `ω` is kept.
- **S** `introduction.md:57`: `string result;` relies on an empty default, which has not been taught.
- **N** `about.md:97-105`: mark `isDigit` as in `std.ascii` only.
- **N** `exemplar.d:24`: call `toLower` only for capitals, as the instructions say.

### `arrays` / `bird-watcher`

**Minor fixes.** Passed on run 1. Must Fix: `$` in `about.md`.

- **S** `introduction.md:63-70`: show `foreach (i, ref score; scores)`, which task 4 needs.
- **S** `introduction.md:72-73`: "a compile error" is true only of a dynamic array's length.
- **S** `introduction.md:74`: split this sentence, and show the subtraction trap as code.
- **S** `about.md:23`: "the rules for strings too" needs an exception, since a string's elements cannot be assigned.

### `slices` / `elyses-enchantments`

**Minor fixes.** Passed on run 1.

- **S** `elyses_enchantments.d:128`: test that task 7 leaves its stack unchanged. `return remove(stack, 0);` damages it, and passes *(confirmed)*.
- **S** `about.md:40`: the sentence about `[]` on both sides does not describe its example, and `b` is not declared.
- **S** `about.md:58`: `.idup` works with any array, not only characters.
- **S** `about.md:104`: `g.remove(1)` is UFCS, which has not been taught.
- **S** `introduction.md:66`: show the changed array, `[10, 30, 40, 40]`.
- **N** `introduction.md:54`: show an element on the left of `~`, for task 6.

### `functions` / `lasagna-master`

**Ready.** Took 2 runs, because of `size_t` in task 1.

- **S** `instructions.md:15`: say that the length of an array is not an `int`, and has to be converted.
- **S** `introduction.md:68-91`: nested functions and early return are taught, but not needed. Shorten them, or say that they are optional.
- **N** `introduction.md:5-7`: show `void` and `return;` as code.

### `default-parameters` / `lillys-lasagna-leftovers`

**Minor fixes.** Passed on run 1. Must Fix: two statements about named arguments, and the icon.

- **S** `about.md:19,23`: add "Without named arguments,".
- **S** `links.json`: the second link should be to `parameter_flexibility.html`.

### `ufcs` / `high-school-sweetheart`

**Minor fixes.** Passed on run 1. Must Fix: nested functions, private members, and the icon.

- **N** `about.md:37`: `s.length` is a built-in property, not a function.

### `enums` / `logs-logs-logs`

**Ready.** Passed on run 1.

- **S** `introduction.md:5`: connect this to the `enum` constants of `basics`.
- **S** `introduction.md:50-51`: say what goes wrong after an unchecked cast (a `SwitchError`).
- **N** `about.md:124`: the quoted error differs from the one that DMD 2.114 prints.
- **N** `logs_logs_logs.d:44-62`: give each of the seven asserts its own message.

### `structs` / `need-for-speed`

**Ready**, apart from the broken sentence in the Must Fix table. Passed on run 1.

- **S** `need_for_speed.d:55`: name the four fields in the message.
- **N** `about.md:57-60`: explain the rule `battery -= speed`.
- **N** `about.md:121`: only a dynamic array shares its elements.

### `overloading` / `wizards-and-warriors-2`

**Minor fixes.** Passed on run 1. Must Fix: functions from two modules.

- **S** `wizards_and_warriors_2.d:125,156`: add "and returns a string", as in the other messages.
- **N** `introduction.md:53`: "methods" here, but "member functions" in `structs`.

The reviewer could not confirm the error messages for ambiguous calls; they are correct *(confirmed)*.

### `operator-overloading` / `hyperia-forex`

**Needs work**, for its guards. Passed on run 1. Must Fix: the guards, and `!a`.

- **S** `introduction.md:51`: explain the `!`.
- **S** `introduction.md:75`: show a constraint for two operators, with `||`, which task 6 needs.
- **N** `instructions.md:3`: "back to Hyperia" assumes `hyperinflation-hits-hyperia`, which is on another branch.

This is the heaviest introduction of its batch: template parameters, `static if` and constraints come together, before `templates`.
The roadmap accepts this.

### `string-formatting` / `party-robot`

**Minor fixes.** Passed on run 1.

- **S** `introduction.md:16`: explains `%s` by `writeln`, which no introduction teaches.
- **S** `introduction.md:29-33`: show a width with text, which task 4 needs.
- **S** `introduction.md:21`: `%d` with a `double` is a run-time error too.
- **N** `about.md:30`: too many values also throws.

### `type-conversion` / `lucky-numbers`

**Needs work**, for its docs. Passed on run 1. Must Fix: the rule about conversions, and `const`.

- **S** `introduction.md:45`, `about.md:79`, `hints.md:20`: `isNumeric` does not tell whether it is "safe to convert". It accepts `"12L"`, `"5f"` and `"1u"`, which `to!double` does not. `design.md` records this for the tests, but the hint still promises it.
- **S** `hints.md:10` and the exemplar: task 1 is solved by arithmetic, so it does not practise conversion.
- **S** `lucky_numbers.d:125`: test `"0"` in task 5.
- **N** `introduction.md:14`: explain why the result is 44 (300 - 256).

### `integer-types` / `hyperinflation-hits-hyperia`

**Minor fixes.** Passed on run 1. The best match of tasks to concept in its batch.

- **S** `hints.md:9`: "cannot show whether it overflowed" is too strong, as dividing the product back does show it.
- **S** `introduction.md:36`: say that `muls` accepts a `long`, which task 1 needs.
- **S** `introduction.md:70`: plain assignment also converts to unsigned.

### `bitwise-operations` / `secrets`

**Minor fixes.** Passed on run 1.

- **S** `introduction.md:28-29`: say that `>>` and `>>>` are the same on a `uint`, the only type in the exercise.
- **N** `introduction.md:31`, `about.md:45`: `>>>=` is missing, and the blurb leaves out `>>>`.
- **N** `introduction.md:41-44`: show the value after each line.

### `recursion` / `pipers-pie`

**Ready**, apart from its icon. Passed on run 1.

- **S** `introduction.md:31-32`: say that a missing base case shows only `Program exited with code -11`.
- **S** `introduction.md`: say what an `int` times a `long` gives.
- **N** `about.md:6-19`: the main example is the solution to task 1.

### `associative-arrays` / `gross-store`

**Needs work.** Passed on run 1, but by copying patterns that had not been taught. Must Fix: the prerequisites, and copied keys.

- **S** `introduction.md:34-43`: start with `if ("ada" in ages)` and `!in`, before pointers. `!in`, which the exemplar uses, is in neither document.
- **S** `introduction.md:76-78`: show a `ref` parameter as code.

### `tuples` / `tisbury-treasure-hunt`

**Minor fixes.** Passed on run 1.

- **S** `introduction.md:39`: say that `tuple(...)` cannot be returned as a type with named fields: use the type's name.
- **S** `introduction.md:40`: say what the initial values are.
- **N** `instructions.md:16`: "apart from the two `Coordinate` values" is unclear.
- **N** `instructions.md:26`: "Convert a coordinate" would match the function.

### `multi-dimensional-arrays` / `exercism-matrix`

**Needs work.** Took 2 runs. Must Fix: rows of a `const` array.

- **S** `hints.md:11-19`: move the advice on `const` to "General", as it matters from task 2.
- **S** `introduction.md:57-66`: the example is the whole of task 2.

### `higher-order-functions` / `cheese-club`

**Ready.** Passed on run 1. Writing `filter` and `map` by hand prepares well for `ranges`.

- **S** `introduction.md:65-66`: `&name` gives a function pointer only for a function that is not nested.
- **S** `about.md:70`: nested functions can also use variables around them.
- **N** `about.md:92`: give the remedy, `x => twice(x)`.

### `ranges` / `boutique-bookkeeping`

**Minor fixes.** Took 3 versions, two of which did not compile. Must Fix: lazy ranges, and the icon.

- **S** `introduction.md`, "Lazy ranges": explain that `.array` on a `const` array gives `const` elements, so start from a `.dup`. Every function in the exercise has such a parameter.
- **S** `introduction.md:38-45`: say that the result of `sort` is not an array.
- **S** `introduction.md:20,33`: show `minElement` with a function, which task 4 needs.
- **S** `about.md:66`: not all of these take a function.
- **N** `about.md:99`: `sort!"a > b"` is not explained.
- **N** `introduction.md:39`: show `sort` without a `!`.

### `nullable` / `name-badges`

**Ready.** Passed on run 1.

- **S** `about.md:57`: a `Nullable` acts as its value only with `==`; `<` and `+` do not compile *(confirmed)*.
- **S** `introduction.md:35`: show the error for `get` on an empty value, whose line number is in the library.
- **S** `instructions.md:39-47`: tasks 4 and 5 have no example.
- **N** `name_badges.d`, task 6: also check the department.
- **N** `about.md:94`: split the bullet.

### `exceptions` / `calculator-conundrum`

**Needs work.** Passed on run 1, but only by knowing `ref`. Must Fix: the prerequisites.

- **S** `instructions.md:49-61`: task 5 does not need a scope guard, since `attempts++` on the first line passes. Counting only the failures would call for `scope(failure)`.
- **S** `calculator_conundrum.d:42,63,100`: `assertThrown` and `collectExceptionMsg` are explained only in `about.md`.
- **S** `instructions.md:32`: say that a missing check shows only `Program exited with code -8`.
- **N** `calculator_conundrum.d:54,68`: name the operation in these comments.
- **N** `instructions.md:8`: "calculation" is clearer than "sum".

### `classes` / `ellens-alien-game`

**Minor fixes.** Passed on run 1. Must Fix: the icon.

- **S** `instructions.md:57`: say that a missing `null` check shows only `Program exited with code -11`.
- **S** `introduction.md:31`: say that a class with no constructor is made with `new Counter`, which `properties` and `interfaces` rely on.
- **S** `introduction.md:61`: show `!is null`, since `!= null` does not compile.
- **N** `introduction.md:48`: the colon leads to the wrong example.

### `properties` / `weighing-machine`

**Minor fixes.** Passed on run 1. Must Fix: `@property`.

- **S** `introduction.md:32`: two functions share a name, and `overloading` is on another branch.
- **S** `introduction.md:28`: say that `car.speed += 5` does not compile.
- **S** `weighing_machine.d`, tasks 1 and 4: nothing tests that the read-only properties are read-only.

### `inheritance` / `wizards-and-warriors`

**Minor fixes.** Passed on run 1. The best-fitting exercise of its batch.

- **S** `wizards_and_warriors.d:90-126`: a wizard who does no damage to a vulnerable target passes *(confirmed)*. Test one wizard against another.
- **S** `wizards_and_warriors.d:75`: say that a class which leaves out an abstract method cannot be made.
- **S** `about.md:67-74`: a missing `override` and a misspelled method are different errors.
- **S** `introduction.md:73`: explain a reference used as a condition.
- **N** `introduction.md:41`: a constructor is not always needed.
- **N** `introduction.md:39`: `protected` also allows code in the same file.

### `interfaces` / `remote-control-competition`

**Needs work.** Passed on run 1, with a sort written by hand. Must Fix: `sort` and `.dup`.

- **S** `hints.md:23`: say to copy the array first.
- **S** `instructions.md:26-33`: tasks 2 and 3 have no example.
- **S** `about.md:84`: `opEquals` is for `==`, not for ordering.
- **S** `introduction.md:67` and the exemplar: `opCmp` by subtraction can overflow, and `operator-overloading` does it differently. Use comparisons in both.
- **N** "Ordering objects" is a second topic, which is why task 4 feels separate.

### `templates` / `treasure-chest`

**Needs work**, for its tests. Passed on run 1. Must Fix: the guards and the constraint.

- **S** `introduction.md:67-75`: show a `T[]` parameter, which tasks 3 and 4 need.
- **S** `about.md:36`: "You have already used it" is not true of this chain.
- **S** `hints.md:20-23`: warn that `T total;` is `nan` for a `double`.

### `immutability` / `authentication-system`

**Minor fixes.** Passed on run 1. Its failure messages are a good model.

- **S** `introduction.md:54-65`: show a whole small class, and a line that fails, for the two return types.
- **S** `about.md:29,96`: these rules hold for shared data; a plain `int` is simply copied.
- **S** `instructions.md:18-20`: say whether the `ref` has to stay.
- **N** `authentication_system.d:155`: give this check a message.

The structure reviewer adds that tasks 1 to 3 have no example.

### `contracts` / `safety-harness`

**Minor fixes.** Passed on run 1. Must Fix: `derate`, and the icon.

- **S** `introduction.md:27`: show a member function with two `in` contracts, one of which uses a field.
- **S** `instructions.md:24,34`: tell the student that the tests cannot check `out` contracts, as `design.md` does.
- **N** `safety_harness.d:9`: "the constructor function" should be "the constructor".

### `regular-expressions` / `regular-chatbot`

**Minor fixes.** Passed on run 1.

- **S** `introduction.md:11`, `about.md:14`: `.` does not match a new line.
- **S** `introduction.md:38`: show the `"i"` option as code, for task 1.
- **S** `introduction.md:37`: say that `hit` must not be read when there is no match.
- **N** `instructions.md:8`: "Chatbots" also matches, so do not call it a word.

### `randomness` / `captains-log`

**Needs work.** Took 2 runs. Must Fix: the prerequisites, and the dice test.

- **S** `captains_log.d:182-186`: a generator made inside the loop is caught only by luck, under a misleading comment. The test for every face catches it if it comes first.
- **S** `captains_log.d:37,50,58,70,139`: the tests use associative arrays and `to!int`, which have not been taught.
- **S** `introduction.md:17`: explain the `!`, or leave it to `about.md`.
- **S** `about.md:39-46`: say that a `Random` is copied when it is passed by value.
- **N** Hints for task 4, the wording of `captains_log.d:94,118`, and of `introduction.md:36`.

### `dates-times` / `booking-up-for-beauty`

**Minor fixes.** Passed on run 1.

- **S** `introduction.md:38`: show `catch (DateTimeException e)`.
- **S** `introduction.md:26`: "a member of the enum `Month`" assumes `enums`.
- **S** `hints.md:31`: the cast is not needed with `%02d`.
- **S** `about.md:91-96`: show a function that takes the time.
- **N** `introduction.md:10`: explain an `import` without a list of names.
- **N** `about.md:84`: "rounded down" is wrong for a negative duration.
- **N** `about.md:58`: show `add!"months"`.

### `compile-time` (docs only)

**Minor fixes.** Accurate, and fits after `templates`. Must Fix: the empty introduction.

- **S** `about.md:92-101`: show a use of `static foreach` that `foreach` could not do.
- **S** `about.md:13-16`: link `recursion`.
- **S** `about.md:61`: call `bitsFor`, and show the result.
- **N** `about.md:105`: wording.
- **N** `about.md:53`: `__ctfe` has no example.

### `pointers` (docs only)

**Minor fixes.** Short and well judged. Must Fix: the empty introduction, and "checked".

- **S** `about.md:35-39`: declare `counts`, and explain the declaration in the `if`.
- **N** `about.md:59`: `new` on a class gives a reference, not a pointer.

## Structure and readiness

**Order**: sensible, apart from the place of `functions` (see Themes).
No introduction teaches `writeln`, the main tool for debugging.
Function attributes (`pure`, `nothrow`, `@safe`) are in no concept, although `config.json` names `@safe` as a key feature.

**Concepts with no exercise**: only two `about.md` files link to `pointers`, and two to `compile-time`.
Links from `structs`, `classes` and `nullable`, and from `enums` and `immutability`, would help.

**Difficulty**: it rises steadily as far as `structs`, and is uneven after that.
From reading alone, the structure reviewer found `secrets`, `booking-up-for-beauty` and `elyses-enchantments` easy for their place, and `hyperia-forex`, `treasure-chest`, `authentication-system` and `pipers-pie` a jump.
The student reviewers did not report `pipers-pie` or `authentication-system` as hard.

**Consistency**: high.
Small differences: read-only parameters are plain, `in` or `const`, depending on the exercise, and 22 of the 39 `hints.md` files link to no concept.
Some generated introductions repeat a heading, such as "Templates" twice.
Four blurbs promise more than the introduction teaches (`regular-expressions`, `dates-times`, `inheritance` and `slices`).

**Other track files**: `docs/LEARNING.md` links to freenode, DConf 2016 and the old bug tracker.
`docs/INSTALLATION.md` does not name DMD 2.113 as the version to have.
`docs/RESOURCES.md` leaves out *Programming in D* and the Dlang Tour.

**Before students see the syllabus**:

1. Apply the Must Fix findings.
2. Give the `about.md` files, and the 25 exercises from `need-for-speed` onwards, their own review pass.
3. Fill in `FEATURES` in `bin/check-prerequisites`, first for `ref`, `out`, `const` parameters and `.dup`.
   It is empty, so the check finds nothing; those patterns would have caught several findings here.
4. Decide on `dflags "-checkaction=context"`, the open question in `STATUS.md`.
   The runner gives one status and one message for a whole exercise, so showing both values would help students a great deal.
5. Try one exercise on the real website.
6. Set `status.concept_exercises` to `true` in `config.json`, and move the 39 exercises from `wip` to `beta`.
7. Later, give the practice exercises `practices` and `prerequisites`: none of the 94 has either.

## Checks

| Check | Result |
| ----- | ------ |
| `review_tool.py verify` (DMD 2.114) | All 39 exemplars pass, and all 39 stubs compile. It lists 10 stubs as problems because they do not stop at "Please implement ...". Each was run again, and stops at a message of its own, such as "Please add the fields and the constructor of Car", as designed |
| `bin/verify-exercises-in-docker`, for each concept exercise (DMD 2.113.1) | All 39 pass |
| `bin/configlet lint` | Passes |
| `bin/configlet generate` | Every introduction is up to date |
| `bin/configlet fmt` | Every exercise config is formatted |
| `bin/check-prerequisites --strict` | 0 errors and 0 warnings, but its check of the exemplars has no patterns yet |
| Examples in the docs | Compiled and run by the reviewers with `-debug -w -de`. The exceptions are in the findings |
| External links | All loaded, by the reviewers' checks. Links to `exercism.org` concepts are broken until the track is published |

Not run: the website itself, and the practice exercises.

## Decisions

On 2026-12-21, the user asked for all the findings to be applied, including those in `about.md` files, and for the prerequisites to change where that was recommended.
The findings above describe the state before those changes.

**Prerequisites**, which now differ from those reviewed:

| Concept | Prerequisites |
| ------- | ------------- |
| `functions` | `arrays`, `strings` |
| `type-conversion` | `functions` |
| `associative-arrays` | `functions` |
| `multi-dimensional-arrays` | `slices`, `functions` |
| `higher-order-functions` | `multi-dimensional-arrays`, which now brings in `functions` |
| `exceptions` | `functions`, `string-formatting`, `switch-statements` |
| `randomness` | `functions`, `slices`, `string-formatting` |
| `interfaces` | `inheritance`, `slices` |

**Applied differently**:

- `hyperia-forex`, task 4: `opBinary` already exists after task 3, so its guard still compiles a call, and a mistake there still hides the compiler's error. The message and the instructions now say so.
- `calculator-conundrum`, task 5 now counts only the failures, so that it needs a scope guard.

**Not applied**:

- The icon of `currency-exchange` is still `hyperia-forex`, as there is no icon under its own slug.
- The exemplar of `lucky-numbers` still uses arithmetic in task 1; its hint now offers both ways.
- `lasagna-master` still uses `in` where later exercises use `const`, since it teaches both.
- `interfaces` still covers ordering objects as a second topic.
- The remarks on difficulty, which proposed no change.

**Left to do before a launch**: numbers 2, 4, 5, 6 and 7 of the list in "Structure and readiness".
Of number 2, only the `about.md` files are left: the 25 exercises had their review pass later the same day, and its findings were applied.

After the changes, all 39 exemplars pass in the test runner's image, every stub compiles and stops with its own message, and twelve deliberately wrong solutions, including those that passed before, now fail as they should.
`ruff` is not installed here, so `bin/check-prerequisites` was run, but not linted.
