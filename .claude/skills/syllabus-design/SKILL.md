---
name: syllabus-design
description: Propose an ordered syllabus of concepts and concept exercises for the Exercism D track, based on the syllabi of other tracks. Use when asked to plan, outline, extend or reorder the D syllabus, or to decide which concept comes next.
---

# Syllabus design

This never starts from a blank sheet.
Many other tracks have a syllabus, and they are not all equally successful.

## Tracks to copy from, best first

Clones are under `../../exclones/<track>/`; read `config.json` (`concepts[]` and `exercises.concept[]`) and `concepts/`.

1. **Julia** and **R**: the user wrote most of these, so they show the user's style, and how they keep to one concept per exercise.
2. **Ballerina**, in `../ballerina_scratch/`, and **Scheme**, in `../scheme_scratch/`: the syllabi the user finished most recently.
   Their `docs/learning-path-development/` show the planning documents this track should end up with: the roadmap, the generated flowchart, `STATUS.md` (Ballerina), and `DECISIONS.md`, `REVIEW_GUIDE.md` and `REVIEW_TRACKER.md` (Scheme).
3. **Free Pascal**, in `../free-pascal_scratch/`, whose skills these were adapted from, and **Fortran**, in `../fortran_scratch/`: syllabi in progress, planned the same way, for compiled, statically typed languages.
4. For content, the tracks whose languages are closest to D: **C#** and **Java** (classes, interfaces, exceptions, generics, garbage collection), **C++** (templates, value and reference semantics; `cpp` has a syllabus), **Go** (structs, slices, maps), **Rust** (ranges much like iterators, traits beside templates, `Option`-like types) and **C** (concept docs, no concept exercises).
   D's syntax is close to C's, Java's and C#'s, so their stories usually port with little change.

To see which tracks teach a concept, use the `find-concept-exercises` skill or `../../exclones/concept_exercises.md`.
The D Language Specification, <https://dlang.org/spec/spec.html>, and Ali Çehreli's *Programming in D*, <https://ddili.org/ders/d.en/>, which is ordered for learners from the first program to templates and ranges, are good checks that nothing is missing.

## Rules

These are enforced by `bin/configlet lint` or are track policy:

- The first concept is `basics`, taught by an exercise named `lasagna` (not a longer name such as `lucians-luscious-lasagna`).
- Concepts and concept exercises are strictly 1:1, as in Julia, R, Scheme and Ballerina: each exercise teaches exactly one concept, and each concept is taught by at most one exercise (none, if it is docs only).
- Every exercise except `lasagna` has one or more `prerequisites`, and each prerequisite must be a concept taught by some other exercise.
- The prerequisite graph has no cycles.
- Each exercise must be solvable with its own concept plus those up its prerequisite chain.

The 1:1 rule makes the start of the syllabus harder to design: `conditionals` and `numbers` tend to compete for which comes first.
On Scheme the user chose `booleans`, then `conditionals` and `numbers`, both depending only on `booleans`; see what Ballerina and Free Pascal chose in their roadmaps.
That choice has not been made for D: put it to the user.

## D-specific constraints

- Everything must compile with DMD 2.113 and the flags `dub test` uses, using only druntime and Phobos (see **D** in `CLAUDE.md`).
  Warnings and deprecations are compile errors, so an exercise cannot ask for anything that makes the compiler warn.
- `basics` needs less than in many compiled languages: a module line, functions with typed parameters and a return type, `return`, `auto` and local variables, and comments.
  It must cover enough to read a stub, and to replace a function's body with real code.
  The student's file also holds the tests, so `basics` should say what the `unittest` blocks are, and that the student need not change them.
- The test harness limits what an exercise can do: see **The test harness** in `CLAUDE.md`.
  Any type with `==` can be compared, so the tests need no conversions; floating-point results need `isClose`, and exceptions need `assertThrown`, which a student meets in the tests before the concept that teaches them.
  The tests stop at the first failure, and the runner reports one result for the whole exercise, so the tasks of an exercise should be in the order a student will do them.
- D has features few other tracks teach, which need their own concepts and their own stories: for example `immutable` beside `const`, default initialization (`int.init`, `double.nan`, `char.init`), integer types of fixed sizes with unchecked overflow, strings as arrays of UTF-8 `char` (and `wchar`, `dchar`), slices sharing memory, built-in associative arrays, `foreach` over ranges, ranges and `std.algorithm`, uniform function call syntax (UFCS), templates with constraints, compile-time function evaluation, `static if`, mixins, structs as value types beside classes as reference types, scope guards (`scope(exit)`), contracts (`in` and `out`), `final switch`, function attributes (`pure`, `nothrow`, `@safe`, `@nogc`), and `unittest` blocks themselves.
- D has a garbage collector, closures and delegates, so stories from Java, C# and JavaScript port more easily than to Pascal or C.
  `@nogc`, manual memory management and `-betterC` are out of scope unless the user wants them.
- Much of what other languages build in comes from Phobos: `std.conv` (`to`), `std.format`, `std.string`, `std.algorithm`, `std.range`, `std.typecons` (`Tuple`, `Nullable`), `std.datetime`, `std.regex`, `std.random`, `std.math`.
  Decide with the user how far the syllabus reaches into Phobos, and whether a library module gets a concept of its own.

## What to produce

The plan lives in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, which the other skills read.
If it exists, read it first, and propose changes to it rather than starting again.
If not, this is the first run: create it once the user agrees to a proposal, modelled on `../free-pascal_scratch/docs/learning-path-development/LEARNING_PATH_ROADMAP.md` and `../ballerina_scratch/docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, with their sections **Design principles**, **Open questions** and **Concepts**.

1. Show the proposal as an ordered table with the columns: concept slug, exercise slug, prerequisites, source track/exercise to adapt.
2. Once the user agrees, write it into the roadmap: one entry per concept, in syllabus order, in exactly this format, which the `flowchart` skill and `bin/check-prerequisites` parse:

   ```markdown
   ### `basics`

   - **Prerequisites**: None
   - **Teaches**: ...
   - **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): ...
   - **Note**: (only where needed)
   ```

   A concept without an exercise has `- **Concept Exercise**: None: docs only`.
   A finished concept has ` ✅` at the end of its heading.
   Do not change entries marked ✅ without asking, since their docs and exercise already exist.
   Record undecided choices under **Open questions**.
3. After changing the roadmap, run the `flowchart` skill to regenerate `docs/learning-path-development/flowchart.md`.
4. On request, a draft of `concepts[]` and `exercises.concept[]` for `config.json`, with `status: "wip"` and placeholder UUIDs that `bin/configlet uuid` will replace.
