# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
Like the roadmap, it is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-20.

## Where things stand

- The fork has its `CLAUDE.md`, skills and `bin/check-prerequisites`, adapted from the Free Pascal fork, which adapted them from the Ballerina fork.
- `LEARNING_PATH_ROADMAP.md` plans 41 concepts (39 with an exercise; `compile-time` and `pointers` docs only), agreed on 2026-12-20, with its flowchart in `flowchart.md`.
- All 41 concepts have an `about.md`, `links.json` and `.meta/config.json`, written on 2026-12-20, and an entry in `config.json`; the docs-only `compile-time` and `pointers` are marked ✅ in the roadmap.
  Each `introduction.md` is only a `# Introduction` heading, to be written with the concept's exercise, except those of concepts whose exercise is written.
  The examples in each `about.md` were compiled and run with DMD 2.114 and `-debug -w -de`, and the links were checked; apart from `booleans`, the docs have not yet been through `review-concept-docs`.
- The first concept exercise, `lasagna`, was written on 2026-12-21, with `status` `wip`.
  It passes in the Docker test runner.
  It was reviewed with `review-concept-exercise` the same day, and the findings applied; it has not yet been tried on the website.
- The second, `annalyns-infiltration`, was written, reviewed and revised on 2026-12-21, with `status` `wip`; the `booleans` docs were reviewed first.
- The third, `currency-exchange`, was written, reviewed and revised on 2026-12-21, with `status` `wip`.
  The `numbers` `about.md` covers `%` only for integers, so task 5 is meant to be solved by subtraction.
- `cars-assemble` (`conditionals`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
- `log-levels` (`strings`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
- `interest-is-interesting` (`loops`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
- `blackjack` (`switch-statements`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
- `squeaky-clean` (`chars`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
  Each task adds a function, unlike the source, where each task changes the same one.
- `bird-watcher` (`arrays`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
- `elyses-enchantments` (`slices`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
- `lasagna-master` (`functions`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
  It adds a task for `ref` that the Go source does not have.
- `lillys-lasagna-leftovers` (`default-parameters`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
- `high-school-sweetheart` (`ufcs`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
- `logs-logs-logs` (`enums`) was written, reviewed and revised on 2026-12-21, with `status` `wip`.
  The stub names the enum's members, and the student writes their values, so no `static if` is needed.
- `need-for-speed` (`structs`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student writes the fields and the constructor (decided by the user), and the stub gives the method headers.
- `wizards-and-warriors-2` (`overloading`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student declares the overloads, since they are what the concept teaches, so the stub has only the types.
- `hyperia-forex` (`operator-overloading`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student declares the operator functions; a memo field that equality ignores gives `opEquals` a purpose.
- `party-robot` (`string-formatting`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `lucky-numbers` (`type-conversion`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `hyperinflation-hits-hyperia` (`integer-types`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `secrets` (`bitwise-operations`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `pipers-pie` (`recursion`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `gross-store` (`associative-arrays`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `tisbury-treasure-hunt` (`tuples`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The stub declares the tuple types, as tuples are practised in the function bodies.
- `exercism-matrix` (`multi-dimensional-arrays`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `cheese-club` (`higher-order-functions`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `boutique-bookkeeping` (`ranges`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `name-badges` (`nullable`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `calculator-conundrum` (`exceptions`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
- `ellens-alien-game` (`classes`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student writes the fields and the constructor, and the stub gives the method headers.
- `weighing-machine` (`properties`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student writes the fields and the constructor, and the stub gives the property headers.
- `wizards-and-warriors` (`inheritance`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student writes the subclasses; the stub gives the abstract base class.
- `remote-control-competition` (`interfaces`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student writes the interface methods, the fields and the lists of interfaces; the stub gives empty interfaces and the class method headers.
- `treasure-chest` (`templates`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student writes every template, so the stub is nearly empty.
- `authentication-system` (`immutability`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student changes the method headers, and the tests check what compiles at run time, so each failure has a message.
- `safety-harness` (`contracts`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  The student writes the bodies and contracts; no test can tell whether an `out` contract is there.
- `regular-chatbot` (`regular-expressions`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  No test can require a regular expression.
- `captains-log` (`randomness`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  Task 1 returns a string, since std.random.choice does not accept a char[] or string.
- `booking-up-for-beauty` (`dates-times`) was written and verified, with no separate review pass, on 2026-12-21, with `status` `wip`.
  Uses ISO input, since arrays are not a prerequisite; now and year are arguments.
- Where an `about.md` differs from the roadmap's **Teaches** list: `toUpper` and `toLower` are imported from `std.uni` and `startsWith` from `std.algorithm.searching` (`std.string` also accepts them, but is not where they are defined), and `isDigit` is in `std.ascii` only.
  `default-parameters` also mentions named arguments, which DMD 2.113 supports.

- The whole syllabus was reviewed on 2026-12-21 with `review-syllabus`, and the user asked for all the findings to be applied: see `syllabus-review.md`, which also lists the few that were not, and what is left to do before a launch.

## Decisions

These were made on 2026-12-20, when the skills were adapted, and are provisional until `lasagna` has been written and tried in the real test runner.

- **Concept exercise files**: as for practice exercises, `dub.sdl` and `source/<snake>.d`, which holds both the stub and the tests, as `files.solution` and `files.test` in `config.json` say; the exemplar is `.meta/exemplar.d`, with the code and no tests.
- **Splicing**: the tests are everything in `source/<snake>.d` from its first line that starts with `unittest`.
  `bin/test-exercise` and `bin/verify-exercises-in-docker` were changed on 2026-12-20 to splice a concept exercise's exemplar (`files.exemplar`) with its tests, and to split the file only at a `unittest` in column 1, as `generators/generate` already did; every practice exercise splits at the same line as before.
- **Stubs**: every function the tests call is declared, with the body `assert(false, "Please implement the <name> function");`.
  That compiles in any function, including `pure` and `nothrow` ones, needs no `return`, and makes the tests stop at the first function not yet written, with a message that names it.
  The practice stubs are no model: some do not compile, and some declare nothing.
- **Tests**: one `unittest` block per task, starting with a `// Task N: Title` comment, with a comment above each `assert` that says what it checks.
  No `allTestsEnabled` or `static if`: every test is enabled, as the runner would enable them anyway, and a student working task by task is stopped by the stub's message, not by a failing test.
  The alternative is the practice exercises' `allTestsEnabled` workflow; revisit this if the first exercises show a need.

- **Parts of a declaration that the exercise teaches** (decided by the user, 2026-12-21, for `lillys-lasagna-leftovers`): the student writes the default values, so the stubs leave them out.
  A test that would then not compile goes inside `static if (__traits(compiles, ...))`, with an `else` branch of `assert(false, "Please give <name> a default value");`.
  This is an exception to the rule of no `static if` above.
  When the student writes a template, test only that its name exists, with `__traits(hasMember, ...)` or `__traits(compiles, __traits(identifier, name))`: a guard that compiles a call hides every mistake inside the template (from the syllabus review).
  For `structs` (*Need for Speed*), the user decided that the student writes the fields and the constructors, and the stub gives the method headers; follow the same split for `classes`, `properties` and `interfaces`.

## The test runner

- DMD 2.113, in the runner, types an array literal of two different classes as `Object[]`, even when both implement one interface; the local 2.114 accepts it as an array of the interface.
  Give each object a variable of the interface type first. Only `bin/verify-exercises-in-docker` catches this.

Read from `exercism/d-test-runner` on GitHub on 2026-12-20 (`Dockerfile` and `bin/run.sh`), and run in Docker on a trial `lasagna` in the scratchpad:

- The image is Debian with DMD 2.113.1 and `dub`, and no network.
- It changes `allTestsEnabled = 0` to `allTestsEnabled = 1`, runs `dub test`, and writes `results.json` **version 1**: one `status` for the whole exercise, with no result per test.
- `fail` when the tests ran and failed, `error` when the output contains `failed with exit code` (a compile error), and `pass` otherwise.
  For `fail` and `error`, `message` is the output of `dub test` without stack-trace lines, the `----------------` line and `dub`'s progress lines.
- A stub stopped as expected: `status` `fail`, `message` ending `core.exception.AssertError@source/lasagna.d(5): Please implement the expectedMinutesInOven function`, `1/1 modules FAILED unittests`, `Error Program exited with code 1`.
- A failing `assert` with no message shows only `unittest failure` and its line number.
  With `dflags "-checkaction=context"` added to `dub.sdl`, the runner showed `41 != 40` instead: see **Open questions**.

## Open questions

- **Showing values in failures**: a third line in `dub.sdl`, `dflags "-checkaction=context"`, makes a failing `assert(a == b)` print both values, which would help students a great deal.
  It works when the runner is given the exercise's `dub.sdl`; check that the website passes it to the runner (and that students who download the exercise get it) before relying on it, and decide whether practice exercises get it too.

## Deferred work

- **Results per test**: the runner would need to report each `unittest` block, or each `assert`, and give each a `task_id`, before the website can show tests under their tasks.
- **Verifying all concept exercises**: `bin/test-all-exercises` covers only practice exercises; concept exercises are checked one at a time with `bin/test-exercise exercises/concept/<slug>`, or all at once with `bin/verify-exercises-in-docker`.
