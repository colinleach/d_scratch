---
name: add-concept-exercise
description: Write a complete concept exercise for the Exercism D track, given a concept slug. Creates exercises/concept/<slug>/ with dub.sdl, the stub with its task-by-task unittest blocks, the exemplar and all docs, adds the entry to config.json, then verifies it with dub test. Use when asked to add, write, scaffold or port a concept exercise for a concept, or after add-concept has drafted a concept.
---

# Add Concept Exercise

Full documentation is at <https://exercism.org/docs/building/tracks/concept-exercises>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

Once `exercises/concept/lasagna/` (concept `basics`) exists, it is the model for every concept exercise: read it before starting, and copy its structure.
Until then, see `../free-pascal_scratch/exercises/concept/lasagna/` and `../ballerina_scratch/exercises/concept/lasagna/` for the docs and metadata, and a practice exercise, such as `leap` or `hamming`, for the D files.

## Inputs

Collect these, and ask the user for any that are missing:

- **Concept slug**: a concept in `concepts/` and in `concepts[]` of `config.json`.
- **Exercise slug**: kebab-case, named after the story, not the concept (`lasagna` or `bird-count`, not `basics`).
- **Exercise name**: the display name, such as `Lasagna`.
- **Story**: the short narrative that frames the tasks.
- **Author**: the GitHub username for `.meta/config.json`, `colinleach` unless the user says otherwise.

## Before starting

- The concept must already exist in `concepts/<concept>/` and in `concepts[]` of `config.json`.
  If it does not, run the `add-concept` skill first.
- Each concept is taught by exactly one exercise, so check that no entry in `exercises.concept[]` already lists this concept.
- Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites**, **Teaches** list and **Concept Exercise** idea.
  If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before continuing.
  The exercise may use only its own concept plus those up its prerequisite chain.
- Find a source exercise to adapt with the `find-concept-exercises` skill.
  Prefer an existing story (Julia and R first) over inventing one: it comes with an icon and is familiar from other tracks.
  Exercism's list of stories is at <https://exercism.org/docs/building/tracks/stories>.
- Read **D** and **The test harness** in `CLAUDE.md`, and the decisions about stubs and tests in `docs/learning-path-development/STATUS.md`.
- Treat the concept's files in `concepts/<concept>/` as fixed unless the user asks for changes.
  If the exercise needs something the concept's introduction does not teach, stop and say so.
- Decide which items of the concept's **Teaches** list the tasks will practise, and which are out of scope.
  An exercise need not practise everything in `about.md`.
  If in doubt about an item, ask the user.
- Plan the tasks so that each adds new functions, rather than changing a function from an earlier task, as some C# exercises do by adding validation or a default value in a later task.
  A later task's tests would then fail while the student is still on the earlier task, and break the accretive check below: merge such a task into the earlier one, and note it in `design.md`.

## Files to create

In `exercises/concept/<slug>/`, where `<snake>` is the slug with hyphens replaced by underscores (`bird-count` becomes `bird_count`):

- `dub.sdl`: exactly these two lines.

  ```sdl
  name "<slug>"
  buildRequirements "disallowDeprecations"
  ```

- `source/<snake>.d`: the stub, then the tests, in one file, `module <snake>;`.

  ```d
  module lasagna;

  int expectedMinutesInOven()
  {
      assert(false, "Please implement the expectedMinutesInOven function");
  }

  int preparationTimeInMinutes(int layers)
  {
      assert(false, "Please implement the preparationTimeInMinutes function");
  }

  unittest
  {
      // Task 1: Define the expected oven time in minutes

      // The expected oven time is 40 minutes
      assert(expectedMinutesInOven() == 40);
  }

  unittest
  {
      // Task 2: Calculate the preparation time in minutes

      // Preparation time for one layer
      assert(preparationTimeInMinutes(1) == 2);

      // Preparation time for several layers
      assert(preparationTimeInMinutes(4) == 8);
  }
  ```

  The stub declares every function the tests call, with its full signature: parameter names from the instructions, types, and return type.
  It also declares every type the tests use, such as an enum or a struct, unless writing it is part of a task; such a task must come first, since nothing compiles until the type exists.
  Each function's body is only `assert(false, "Please implement the <name> function");`: it needs no `return`, compiles in `pure` and `nothrow` functions, and an unused parameter is not a warning in D.
  Every function must be there, in `lasagna` too: a missing one is a compile error, which fails every task at once.
  The tests stop at the first function not yet written, with that message, so the student sees which function to write next.
  Nothing before the first `unittest` line may contain the word `unittest`, even in a comment: the tools split the file there.
- `.meta/exemplar.d`: the exemplar, the same module with the functions written, and no tests, at the path `config.json` gives for `exemplar`.
  It should be idiomatic, compile cleanly, and use only the concept and its prerequisites.
- The tests, after the stub's code, written by hand, in task order:
  - one `unittest` block per task, which starts with a `// Task N: Title` comment that matches the instructions' heading;
  - in each block, one test per case: a comment that describes it in words, under about 60 characters, then a single `assert`, with a blank line between tests;
  - the actual value on the left of `==`, the expected one on the right, as the practice exercises do: `assert(preparationTimeInMinutes(4) == 8);`;
  - no `allTestsEnabled` and no `static if`: every test is enabled, and the stub's messages stop the run at the first function not yet written (see `STATUS.md`).

  The student reads and keeps this code in their own file, so keep it short and plain, with the arguments written out.
  When a test fails, the student learns only its line number, and its message if it has one: the comment above each `assert` is what tells them what it checks.
  Aim for 3 or more tests per task, including edge cases from the instructions.
  Put imports the tests need inside the block that needs them, such as `import std.exception : assertThrown;` or `import std.math : isClose;`, so that the student's code above does not depend on them.
  A floating-point result needs `isClose`, as in `assert(isClose(dailyRate(16), 128.0));`; its default tolerance is relative, so give `maxAbsDiff` when the expected value is 0.
  Where a task throws an exception, test it with `assertThrown!ExceptionType(call)`, and check its message where the instructions give one, with `collectExceptionMsg` from `std.exception`.
  No test of an early task may call a later task's function.
- `.docs/introduction.md.tpl`: exactly these lines, which pull in the concept's `introduction.md`:

  ```markdown
  # Introduction

  %{concept:<concept>}
  ```

  If the concept's `introduction.md` is still a stub, write it first.
  Then generate `.docs/introduction.md` with `bin/configlet generate -e <slug> -u -y`; never edit the generated file by hand.
  Whenever the concept's `introduction.md` changes, run the same command again.
- `.docs/instructions.md`: a short story, then a `## N. Title` section per task.
  Each section names the function, gives its parameters and return type, and shows an example as a `d` code block with `// =>` before the result.
- `.docs/hints.md`: a `## General` section, then a section per task with the same `## N. Title` headings as the instructions.
  Hints point towards the right idea or library function and link to documentation.
  Where a hint mentions another concept, as in "as in the Numbers concept", link it with a `concept-` label (see **Links between concepts** in `CLAUDE.md`).
  They never give a line, or part of a line, that can be copied into the solution.
- `.meta/design.md`: the sections Goal, Learning objectives, Out of scope, Concepts, Prerequisites.
  Each learning objective must be taught (in the introduction, instructions or hints) and, where practical, practised (in a task and its tests).
  Reword or drop an objective that is neither.
- `.meta/config.json`: `authors`, `contributors`, `files` (solution and test both `source/<snake>.d`; exemplar `.meta/exemplar.d`), `blurb`, and `forked_from` (for example `["julia/lasagna"]`) if adapted from another track.

Use 4-space indentation and opening braces on their own line in the stub, the exemplar and the tests; there is no formatter to check it.

Then add an entry to `exercises.concept[]` in `config.json` (add the `concept` list if there is not one yet), in syllabus order:

```json
{
  "slug": "<slug>",
  "name": "<Title Case Name>",
  "uuid": "<from bin/configlet uuid>",
  "concepts": ["<concept>"],
  "prerequisites": ["<concept>", ...],
  "status": "wip"
}
```

## Verify

Run each of these from the repository root unless noted, and fix anything that fails.
Report which checks ran and their results; if one could not run, say so, and never report it as passed.

The checks build copies in a new directory in the scratchpad, never in the exercise directory, where `dub test` would leave its executable.
Set these first, and use a new `$tmp` for each solution, or pass `--force` as below:

```sh
slug=<slug>; dir=exercises/concept/$slug; tmp=<new directory in the scratchpad>
src=$(jq -r '.files.solution[0]' "$dir/.meta/config.json")
tests() { sed -n '/^unittest/,$p' "$dir/$src"; }   # the tests, from the stub
```

1. For each learning objective in `.meta/design.md`, name the files that teach it and the task that practises it.
   Check that no task needs anything listed under Out of scope.

2. The exemplar passes:

   ```sh
   bin/test-exercise "$dir"
   ```

   It splices the exemplar with the tests in a temporary directory; the output should end with `1 modules passed unittests`.
   A compile error shows as lines such as `source/lasagna.d(12,5): Error: ...`, then `Error /usr/bin/dmd failed with exit code 1.`: fix it, since every warning and deprecation is an error with the track's flags.

3. The stub compiles, and fails cleanly:

   ```sh
   cp -r "$dir"/. "$tmp" && (cd "$tmp" && dub test --force)
   ```

   There should be no compile error, and the only failure should be `core.exception.AssertError@source/<snake>.d(N): Please implement the <name> function`, for the first function of task 1.

4. The exercise is accretive: for each task K, a solution with tasks 1..K done and the rest still stubs passes every test of tasks 1..K.
   For each K, write to `$tmp/$src` the exemplar's code for tasks 1..K, the stub's code for the rest, then the output of `tests`, and run `(cd "$tmp" && dub test --force)`: it should stop at `Please implement the <name> function` for the first function of task K+1 (and pass, for the last task).
   A test of an early task that calls a later task's function fails this check: reorder the tasks or the tests.

5. Wrong solutions fail.
   Write a few plausible mistakes over the exemplar's code, each followed by the `tests`, and check that a test of the right task fails for each: a missing edge case (zero, a negative number, an empty string or array), a condition checked in the wrong order, an off-by-one, a struct changed through a copy instead of a `ref`, shared state where each value should have its own.
   Also run one correct solution written differently from the exemplar, which should pass.
   Earlier tracks found real gaps in the tests this way.

6. Each example in the instructions gives the result shown, with the exemplar.
   In a new directory, copy `.meta/exemplar.d` to `<snake>.d`, write a `main.d` that imports the module and prints each example's result with `writeln`, and run `dmd -debug -w -de -i -run main.d`.

7. The stub, the exemplar and the tests use 4-space indentation and opening braces on their own line, and the tests follow the layout above.

8. `bin/configlet fmt -e <slug> -u -y` formats the exercise's `.meta/config.json`; then `bin/configlet lint` passes, and `bin/configlet generate` reports nothing outdated.

9. `git status` and `git diff` show changes only in `exercises/concept/<slug>/`, the exercise's entry in `config.json`, and the roadmap.
   No `<slug>-test-library` executable or `.dub/` directory should be in the exercise directory.
   Nothing under `concepts/` should have changed unless the user asked for it.

Where Docker is available, also run `bin/verify-exercises-in-docker <slug>`: it splices the exemplar with the tests in a temporary directory, and runs `exercism/d-test-runner` on the copy; exit status 0 means `"status": "pass"`.

## Finish

Update the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: mark it ✅, and correct its **Teaches** list or **Concept Exercise** line if the exercise turned out different from the plan.

Summarize the exercise for the user: the tasks, the prerequisites, the source it was adapted from, anything that did not fit D, and the checks that ran.
Leave the changes uncommitted for the user to review, and offer a review with the `review-concept-exercise` skill.

Mention these follow-ups, but do them only if asked:

- If the story is new rather than forked from another track, the exercise needs an icon: the `request-exercise-icon` skill opens an issue in the `exercism/website-icons` repository.
- When the exercise is ready for students, change its `status` from `wip` to `beta`.
  When the first concept exercise reaches `beta`, also set `status.concept_exercises` to `true` at the top of `config.json`.
