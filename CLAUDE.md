# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A private hard fork of the Exercism D track, used for experimentation, mainly to develop a concept syllabus: the track has 94 practice exercises, and upstream has no concepts or concept exercises.
Work goes directly on `main`; there is no PR workflow here, and no `.github/` (so no CI runs on push).
The user reviews and commits: leave changes uncommitted unless asked, and push only when asked.

Related directories:

| Path | What it is |
| ---- | ---------- |
| `../free-pascal_scratch/` | the same kind of fork for Free Pascal, with a syllabus well under way; the skills here are adapted from it |
| `../ballerina_scratch/` | the same kind of fork for Ballerina, with a finished syllabus |
| `../scheme_scratch/` | the same kind of fork for Scheme, with a finished syllabus |
| `../fortran_scratch/` | the same kind of fork for Fortran, with a syllabus in progress |
| `../../exclones/` | read-only clones of every Exercism track, with indexes of their concept exercises; `d/` is upstream |

The test runner is `exercism/d-test-runner` on GitHub; there is no local clone.
Edit only this repository unless asked to work on another.

## Commands

```sh
# Run an exercise's tests against its example solution (practice) or exemplar (concept),
# in a temporary directory, with every test enabled
bin/test-exercise exercises/practice/<slug>
bin/test-exercise exercises/concept/<slug>

# The same for every practice exercise (-j N to run N at once)
bin/test-all-exercises [-j N]

# Run the real test runner, in Docker, on the example or exemplar of one exercise, or of all
bin/verify-exercises-in-docker [<slug>]

# Run the tests in a copy of an exercise (see "Running tests" below)
dub test

# Regenerate a practice exercise's tests from canonical data and .meta/test_generator.py
generators/generate <slug>
generators/generate --all

# Scaffold a new practice exercise, then follow its printed instructions
bin/add-practice-exercise <slug>

# Exercism configlet (fetch with bin/fetch-configlet if missing; it is gitignored)
bin/configlet lint
bin/configlet sync
bin/configlet uuid
bin/configlet fmt -e <slug>
bin/configlet generate

# After changing prerequisites: check config.json against the roadmap, the concept- link rules,
# and (heuristically, once it has patterns) that each exemplar uses only concepts up its chain
bin/check-prerequisites [--strict] [--quiet]

# Regenerate the Mermaid concept tree from the syllabus roadmap, once there is one (the `flowchart` skill)
python3 .claude/skills/flowchart/generate_flowchart.py [--check] [--verbose]
```

The Python scripts are checked by `ruff` through `.pre-commit-config.yaml`.

### Running tests

`dub test` compiles the exercise as a library, with its `unittest` blocks, and runs them.
Run it in a copy of the exercise in the scratchpad, not in the repository: it writes a `<slug>-test-library` executable beside `dub.sdl` (gitignored), and to test a reference solution, its code has to be put in place of the stub's.

`dub` keeps its build cache in `~/.dub/cache/<package name>/`, keyed by the package name, not the directory.
When the same exercise is built from several directories, or several times in quick succession, run `dub test --force`, which rebuilds; when builds may run at the same time, also give each its own cache with `DUB_HOME=<new directory> dub test --force`.

`bin/test-exercise` and `bin/verify-exercises-in-docker` are safe: they work on a copy in a temporary directory.
Both splice the reference solution with the tests: they take `.files.example[0]` (practice) or `.files.exemplar[0]` (concept), then append everything in the solution file from its first line that starts with `unittest`, with `allTestsEnabled` set to 1.

## D

The test runner's Docker image installs DMD 2.113.1 and `dub`; the local `dmd` is 2.114.0, so do not use anything new in 2.114.
Solutions, tests and examples may use only D's runtime (`druntime`, with `object`, `core.*`) and standard library, Phobos (`std.*`).
Nothing can be downloaded: the runner has no network, so `dub.sdl` never lists dependencies.

Each exercise's `dub.sdl` has exactly two lines:

```sdl
name "<slug>"
buildRequirements "disallowDeprecations"
```

`dub test` then compiles with `dmd -debug -g -unittest -w -de`, and these flags shape every exercise:

- `-w` turns **warnings into errors**, so the stub, the exemplar and the tests must compile without any.
  An unused variable or parameter is not a warning in D, and nor is code after `assert(false)`.
- `-de` turns **deprecations into errors**: anything deprecated in 2.113 fails to compile.
- `-debug` compiles `debug` statements, and leaves contracts, `assert` and array bounds checks on: an index out of bounds throws a `core.exception.ArrayIndexError`.
- Integer arithmetic is never checked: `int.max + 1` wraps round to `int.min`, silently.

Write idiomatic D in the style of Phobos and the [D style guide][dstyle]: 4-space indentation (the online editor's setting), opening braces on their own line, `camelCase` for functions, variables and enum members, and `PascalCase` for types and template parameters.
Mark parameters a function does not change as `const` or `immutable` where it reads well, as the practice exercises do; attributes such as `pure`, `nothrow` and `@safe` are taught by a concept before an exemplar relies on them.
There is no formatter in use: check layout by eye.
Practice exercises are not all consistent about this.

[dstyle]: https://dlang.org/dstyle.html

## Exercise layout

Each exercise is a directory, where `<snake>` is the slug with hyphens replaced by underscores, as configlet's `%{snake_slug}` writes it (`dnd-character` becomes `dnd_character`):

- `dub.sdl`: the package, as above.
- `source/<snake>.d`: both the **student's solution and the tests**, `module <snake>;`.
  The stub's code comes first, then the tests, which start at the first line that begins with `unittest`.
  `files.solution` and `files.test` in `.meta/config.json` both name this one file.
- `example/<snake>.d` (practice) or `.meta/exemplar.d` (concept): the reference solution, `module <snake>;` with the code and no tests.
- `.meta/config.json` (files and authors), `.meta/tests.toml` (practice only: which canonical case UUIDs are included), `.meta/test_generator.py` (practice, where present), and `.docs/`.

Practice tests are generated by `generators/generate` from `canonical-data.json` and the exercise's `.meta/test_generator.py`, with helpers in `generators/lib.py`.
It keeps whatever comes before the first `unittest` line, and rewrites the rest.

### The test harness

D has unit tests built into the language, and there is no test framework: this shapes what an exercise can ask for.

- Tests are `unittest` blocks at the end of `source/<snake>.d`, after the student's code.
  Each test is a comment that describes it, then one `assert`, such as `assert(isLeap(2000));` or `assert(distance("A", "G") == 1);`.
  Other checks come from Phobos and need an `import` inside the `unittest` block: `assertThrown` and `assertNotThrown` from `std.exception`, `isClose` from `std.math` for floating-point values, and `equal` from `std.algorithm.comparison` for ranges.
  Any type with `==` can be compared directly, including strings, arrays, associative arrays, structs and enums.
- The practice exercises have one `unittest` block, which declares `immutable int allTestsEnabled = 0;`, and puts every test after the first inside `static if (allTestsEnabled)`, so that a student enables the tests one at a time by moving it.
  The test runner changes every `allTestsEnabled = 0` to `allTestsEnabled = 1` before it runs the tests.
- The tests are in the student's own file: the student sees, and can edit, every test.
  They also see the whole of every other `unittest` block, so tests are written to be read.
- A module's tests **stop at the first failure**: the first `assert` that fails, or exception that escapes, ends the run of all its `unittest` blocks, and `dub test` prints one error, such as `core.exception.AssertError@source/leap.d(12): unittest failure`, then `1/1 modules FAILED unittests`.
  Only the line number says which test failed, unless the `assert` has a message (`assert(x == 2, "...")`).
- A stub that does not compile, or a missing function, is a compile error, which fails everything.
- The test runner (`bin/run.sh` in its repository) runs `dub test`, and writes `results.json` **version 1**: a single `status` for the whole exercise, with no result per test, no test names, no test code and no `task_id`.
  - `pass` when `dub test` succeeds;
  - `fail` when the tests ran and one failed, `error` when the compile failed (the output contains `failed with exit code`);
  - for `fail` and `error`, a `message` with the output of `dub test`, without the stack trace's lines (those ending in `[0x...]`), the `----------------` line, and `dub`'s own progress lines.
- The website shows only that message, so the failing line, and any `assert` message, are all the student learns from a failed run.

### Concept exercises and concepts

The plan for the syllabus will be `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, written with the `syllabus-design` skill, where a ✅ marks the concepts already written; keep it in step with `concepts/` and `config.json`.
`docs/learning-path-development/STATUS.md` records decisions made outside the roadmap, what is known about the real test runner, and deferred work; keep it up to date when you decide or defer something.
The syllabus is strictly one concept per concept exercise.
`lasagna` (concept `basics`) will be the first, and the model for the rest.

- `concepts/<slug>/` holds `about.md`, `introduction.md`, `links.json` and `.meta/config.json`; each concept also needs an entry in the top-level `concepts[]`.
- `exercises/concept/<slug>/` has the same files as a practice exercise, without `example/` or `tests.toml`, but with `.meta/exemplar.d`, plus `.docs/` (`introduction.md`, `instructions.md` and `hints.md`) and `.meta/design.md`.
- The exercise's `.docs/introduction.md` is generated from `.docs/introduction.md.tpl` by `bin/configlet generate -e <slug> -u -y`, which pulls in the concept's `introduction.md`.
  Never edit it by hand; rerun the command after changing the concept's introduction.

The tooling is not fully ready for them:

- `bin/test-all-exercises` covers only `exercises/practice/`; `bin/test-exercise` and `bin/verify-exercises-in-docker` cover concept exercises too.
- The test runner gives one result for the whole exercise (see above).

## Writing Markdown docs

These rules apply to concept docs, exercise docs and other Markdown in the track. Exercism's guide is at <https://exercism.org/docs/building/markdown>.

- Use "ventilated prose": one sentence per line, so diffs show only the sentences that changed.
- No trailing spaces.
- Put a blank line before and after every heading and every list.
- Give every document a level-1 heading (`# ...`), and go down only one heading level at a time (`#` to `##`, not `#` to `###`).
- Mark code blocks as `d`, and show results in comments, as in `// => 42`.
- Use reference-style links (`[text][label]`, with `[label]: url` at the bottom of the file), not inline links. Give each label a prefix that says what kind of link it is:
  - `ref-spec-` for the D Language Specification, <https://dlang.org/spec/spec.html>;
  - `ref-phobos-` for the Phobos (and `core`) library reference, <https://dlang.org/phobos/>;
  - `ref-dlang-` for other pages on dlang.org, such as articles and the style guide;
  - `ref-tour-` for the Dlang Tour, <https://tour.dlang.org/>;
  - `ref-book-` for Ali Çehreli's book *Programming in D*, <https://ddili.org/ders/d.en/>;
  - `ref-dwiki-` for the D wiki, <https://wiki.dlang.org/>;
  - `wiki-` for Wikipedia pages;
  - `concept-` for links to other concepts in this syllabus;
  - `web-` for any other web page.
- dlang.org documents only the latest release, which may be newer than the runner's 2.113: check that anything a link describes is not new in a later version.

```markdown
The [D][wiki-d] programming language...

[wiki-d]: https://en.wikipedia.org/wiki/D_(programming_language)
```

### Wording

Everything students read (concept docs, and exercise instructions and hints) avoids contractions: write "cannot", "is not" and "you will", not "can't", "isn't" and "you'll".
They are natural to native English speakers, but confuse students with weaker English.
Possessives, such as "the array's length", are fine.

### Links between concepts

When a concept's docs mention another concept of this syllabus by name, link the mention with a `concept-` label and the concept's URL on the Exercism website:

```markdown
An array, from the [Arrays concept][concept-arrays], holds many values of one type.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
```

These links stay broken until the track is published, which is fine.
Link every mention, not only the first; define each label once per file.

- In `introduction.md`, link only concepts the student has already met: those up the concept's prerequisite chain.
  Introductions otherwise avoid links, but these are an exception.
- In `about.md`, which is a lasting reference, forward links to later concepts and links to docs-only concepts are also fine.
- In an exercise's `.docs/hints.md`, link mentions of concepts too, but only those up the exercise's prerequisite chain.

## Finishing a task

Before finishing, look at `git status` and `git diff`, and run the checks that fit the change (see Commands). Report which checks ran and their results, and which could not run; never claim that a check passed if it did not run.

## Stale material: don't trust

- `docs/TESTS.md` and `exercises/shared/.docs/tests.md` describe the practice exercises' `allTestsEnabled` workflow, and `exercises/shared/.docs/tests.md` names it `all_tests_enabled`.
  Neither says that the test runner enables every test, or that the first failure stops the rest.
- Some practice stubs have functions with only a `// implement this function` comment, which does not compile; others have no stub code at all.
  Neither is a model for concept exercise stubs (see the `add-concept-exercise` skill).
