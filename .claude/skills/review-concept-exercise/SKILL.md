---
name: review-concept-exercise
description: Review a D track concept exercise (exercises/concept/<slug>/) in four areas - instructions, hints and metadata; the stub; the tests; and the exemplar. Read-only; runs the exercise's tests and configlet lint, and reports findings tagged Must Fix, Suggestion or Nit, each with a suggested edit. Use when asked to review, audit or critique a concept exercise, given an exercise or concept slug, or after add-concept-exercise has written one.
---

# Review Concept Exercise

Review a concept exercise in `exercises/concept/<slug>/` for documentation, stub, tests and exemplar.

**This skill is read-only.**
Do not create, edit or delete repository files.
You may run the read-only checks listed below, and build in the scratchpad (never in the repository, where `dub test` would leave its executable, and testing the exemplar would mean putting it in place of the stub).
Report findings; apply them only if the user then asks.

## Workflow

### 1. Find the exercise and its context

1. Take the exercise slug from the user.
   If they give a concept slug instead, find the exercise in `exercises.concept[]` of `config.json` whose `concepts` lists it.
   If they say something like "review this", use the exercise most recently created or discussed.
   Ask only if none of these gives a slug.
2. Read its entry in `config.json`: `concepts`, `prerequisites` and `status`.
3. Read the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
4. Read the concept's `introduction.md` and its prerequisites' introductions, to establish what the learner knows.
5. Read the Markdown rules, **D** and **The test harness** in `CLAUDE.md`, the decisions in `docs/learning-path-development/STATUS.md`, and **The learner** section of the `review-concept-docs` skill: review the docs as that learner.

### 2. Read every file

In `exercises/concept/<slug>/`, where `<snake>` is the slug with hyphens replaced by underscores:

1. `.docs/instructions.md`
2. `.docs/hints.md`
3. `.docs/introduction.md.tpl`, which should contain only `# Introduction` and `%{concept:<concept>}`, and the generated `.docs/introduction.md`
4. `.meta/config.json` and `.meta/design.md`
5. `source/<snake>.d`: the stub, then the tests
6. `.meta/exemplar.d` (the exemplar)
7. `dub.sdl`, which should be exactly `name "<slug>"` and `buildRequirements "disallowDeprecations"`

### 3. Run the checks

Record the exact result of each:

- Follow the **Verify** section of the `add-concept-exercise` skill for the exemplar (passes), the stub (compiles, and stops at `Please implement the <name> function` for the first function of task 1), the accretive check (for one or two values of K), wrong solutions (two or three), and the examples in the instructions.
- From the repository root, run the commands below.
  Without `-u`, `generate` and `fmt` only report; they should find nothing outdated or unformatted.

  ```sh
  bin/configlet lint
  bin/configlet generate
  bin/configlet fmt -e <slug>
  bin/check-prerequisites
  ```

- Where Docker is available, `bin/verify-exercises-in-docker <slug>`.

If a check cannot run, say so; never report it as passed.

### 4. Review four areas

#### A. Instructions, hints and metadata

- **Readable for the learner**: no abrupt jumps, dense sentences, jargon without context, or overload.
- **Complete tasks**: a short story, then numbered `## N. Title` tasks.
  Each names the function, gives its parameters in order with their types, what it returns, and any edge cases or exceptions, with a D example using `// =>`.
- **Prerequisites only**: nothing in the instructions needs D the learner has not been taught.
- **Hints**: a `## General` section, then one section per task with the same headings as the instructions.
  Hints point towards the right idea or library function and link to documentation; they never give a line that can be copied into the solution.
- **Common slips**: check the instructions and hints for the slips listed under **Common slips** in the `review-concept-docs` skill.
  In particular, a mention of another concept in `hints.md`, such as "as in the Numbers concept", needs a `concept-` link, and the exercise's data may use only kinds of value up its prerequisite chain.
- **Markdown and wording**: follow `CLAUDE.md` (ventilated prose, blank lines around headings and lists, heading levels, reference-style links with the right label prefixes, no contractions).
- **`.meta/config.json`**: `authors`, `files` (solution and test both `source/<snake>.d`; exemplar `.meta/exemplar.d`) and a one-sentence `blurb`, consistent with `config.json`.
- **`.meta/design.md`**: each learning objective is taught (in the introduction, instructions or hints) and practised (in a task and its tests).
  Nothing listed under Out of scope is needed by any task.

#### B. Stub

- It declares every function the instructions describe and the tests call, with the same parameter names, order, types and storage classes (`const`, `immutable`, `ref`, `out`), and the same return types and attributes, and every type the tests use.
- Each function's body is only `assert(false, "Please implement the <name> function");`, and the stub contains no part of the solution.
- It gives nothing away that the tasks are meant to teach; where a declaration has to, such as a type the tests use, the instructions do not ask for it.
- Nothing before the first `unittest` line contains the word `unittest`.

#### C. Tests

- One `unittest` block per task, in task order, each starting with a `// Task N: Title` comment that matches the instructions.
- Each test is a comment that says in words what it checks, under about 60 characters, then a single `assert`, actual value first: when a test fails, the student sees only its line number, so the comment is what tells them what went wrong.
- The tests are short and readable, since they are in the student's own file; imports they need are inside the blocks that need them.
- No `allTestsEnabled` or `static if`, unless `STATUS.md` records a decision to use them.
- No test of an early task calls a function of a later task, which would stop the run with `Please implement the <name> function` before the later task is attempted.
- Every task, and every example in the instructions, is covered.
- Edge cases (zero, negative numbers, empty strings or arrays, and so on) and any documented exceptions are tested, with `assertThrown` and the exception's type.
- The comparison really tests the value: a floating-point value is compared with `isClose`, with `maxAbsDiff` where the expected value is 0, and a range with `equal` or after `.array`.
- A correct solution written differently from the exemplar passes, for example one that returns a `string` built in another way, or a `double` that differs in its last digits.

#### D. Exemplar

- Idiomatic D, using only the concept and its prerequisites, and only druntime and Phobos.
- Compiles cleanly with the track's flags, with clear `camelCase` names, 4-space indentation, opening braces on their own line, no dead code or debugging output.
- Models the style the learner should copy.

### 5. Report

Organize the report as:

1. **Summary**: whether the exercise is ready, and the number of findings at each severity.
2. **Checks**: each command run and its result.
3. **Instructions, hints and metadata**
4. **Stub**
5. **Tests**
6. **Exemplar**

Tag each finding with a severity:

- **Must Fix**: a failing check, a wrong or missing test, a mismatch between instructions, stub and tests, solution code in the stub, or something the learner has not been taught that blocks them.
- **Suggestion**: clearer wording, better hints, more idiomatic code, or stronger edge-case tests.
- **Nit**: minor style or Markdown issues.

Give each finding its file and line number, what is wrong, and a concrete suggested edit.
If an area has no findings, write `No issues found.`
