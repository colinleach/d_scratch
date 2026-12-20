---
name: add-concept
description: Write the files for a new concept in the Exercism D track (about.md, introduction.md, links.json, .meta/config.json) and add it to the concepts list in config.json. Use when asked to add, draft or write up a concept, or to port a concept from another track.
---

# Add Concept

Full documentation is at <https://exercism.org/docs/building/tracks/concepts>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

A concept has no executable code, only snippets for illustration, so its files have the same layout in every track.

## Scope

Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
Its **Teaches** list sets the scope of `about.md`, and its **Prerequisites** say what the reader already knows.
If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before writing any files.

Each concept is practised by a single concept exercise, which should be easy for an experienced D programmer and challenging, but not too hard, for a learner.
If the **Teaches** list covers too many distinct functions, statements, types or ideas for one exercise, stop and suggest splitting the concept into smaller ones before writing anything.

## Files to create

Under `concepts/<slug>/`:

- `about.md`: the full documentation of the concept, with plenty of links to further reading.
  The learner reads it after the exercise, as a lasting reference, so it covers the whole **Teaches** list, with nuances, edge cases and common pitfalls.
  This is the most important file.
- `introduction.md`: the learner reads it before and during the exercise, so keep it short: only what the exercise needs, without giving away the solution.
  It can start as a stub with only a `# Introduction` heading.
  Fill it in when the concept exercise is written, since the exercise's `.docs/introduction.md` is generated from it.
- `links.json`: an array of `{"url": ..., "description": ...}` objects.
- `.meta/config.json`: `blurb` (at most 350 characters), `authors` (GitHub usernames) and `contributors` (may be empty).

Then add an entry to `concepts[]` in the top-level `config.json`:

```json
{
  "uuid": "<from bin/configlet uuid>",
  "slug": "<slug>",
  "name": "<Title Case Name>"
}
```

Where `about.md` or `introduction.md` mentions another concept of this syllabus, as in "the Arrays concept", link it with a `concept-` label, following **Links between concepts** in `CLAUDE.md`.
In `introduction.md`, link only concepts up the prerequisite chain.
These links are the one exception to checking that every link loads: they stay broken until the track is published.

Never guess a documentation URL.
Check that every link in `about.md`, `introduction.md` and `links.json` loads, and that each anchor exists on its page.
Check each page's title as well as its status, since a wrong page can load without an error:

```sh
curl -sL -o /dev/null -w '%{http_code}\n' <url>
curl -sL <url> | tr '\n' ' ' | grep -io '<title>[^<]*</title>'
```

For an anchor, such as `https://dlang.org/spec/arrays.html#slicing`, also check that the page has `id="slicing"`.
The Language Specification is precise about the language, the Phobos reference is best for a library function or module, and the Dlang Tour and *Programming in D* are often easier for a learner.
dlang.org documents only the latest release: where a page describes something new, check the changelog, <https://dlang.org/changelog/>, that it is in 2.113 or earlier.

Compile and run every example, as described under **Checking examples** below, and fix any wrong result.
Finish with `bin/configlet lint`, then `git status` and `git diff` to check that only the concept's files and its `config.json` entry changed.
Report which checks ran and their results; if one could not run, say so.

## Next step

Offer to review the docs with the `review-concept-docs` skill.
Each concept is taught by exactly one concept exercise, so then offer to write its exercise with the `add-concept-exercise` skill.

## Sources

Never start from a blank sheet.
Find the same concept on other tracks with the `find-concept-exercises` skill, or with `grep -i '^<slug>' ../../exclones/concept_exercises.md`.
The source files are at `../../exclones/<track>/concepts/<slug>/`.

Look at Julia and R first for the shape of the docs: the user wrote most of those, so they show the house style.
The finished Ballerina and Scheme syllabi, in `../ballerina_scratch/concepts/<slug>/` and `../scheme_scratch/concepts/<slug>/`, and the Free Pascal and Fortran ones in progress, in `../free-pascal_scratch/concepts/<slug>/` and `../fortran_scratch/concepts/<slug>/`, are in the same house style.
For content, tracks whose languages resemble D are often closer: C# and Java (classes, interfaces, exceptions, generics), C++ (templates, structs as values), Go (slices, maps) and Rust (iterators and traits).
The Language Specification has a page for almost every feature of the language, and *Programming in D* has a chapter, with exercises, for most of them.

## Translating from another language

Adapted text will contain claims that are not true of D.

- Rewrite every snippet in idiomatic D, and check it as below.
- Keep to what DMD 2.113, druntime and Phobos support, since the test runner cannot download anything.
- Drop sections about features D does not have, rather than forcing an analogy.
  D's own counterparts, such as ranges for iterators or generators, templates for generics, and `std.typecons.Nullable` for optional values, are explained in their own terms.
- Watch for differences that look small but change results:
  - `/` on two integers is integer division, truncating towards zero, and `%` takes the sign of the dividend, as in C, Java and C#;
  - integer overflow wraps round silently, with no exception;
  - every variable starts at its type's `.init` value, and for floating-point types that is `nan`, not 0, and for `char` it is `0xFF`;
  - `string` is `immutable(char)[]`, an array of UTF-8 code units, so `.length` counts bytes, not characters, and indexing gives a `char`;
  - arrays and slices share memory, while structs and static arrays are copied, and classes are references;
  - `==` compares the contents of arrays and strings, while `is` compares identity;
  - `writeln` prints a `double` with 6 significant digits, so `writeln(2.0 / 3)` prints `0.666667`.

### Checking examples

There is no script for this, so do it by hand, for every example in `about.md` and `introduction.md`:

1. Copy the example into a `.d` file in the scratchpad, as a program:

   ```d
   import std.stdio;

   void main()
   {
       writeln(7 / 2);
   }
   ```

   Wrap fragments in `main`, with a `writeln` for each value the docs show, and add any declarations and imports they need.
   Functions, structs, classes and enums the example declares go outside `main`, at module level.
2. Compile and run it with the flags `dub test` uses:

   ```sh
   dmd -debug -w -de -run example.d
   ```

   `-run` builds in a temporary directory, and leaves no files beside the source.
   For an example that shows a `unittest` block, add `-unittest` (and `-main` if the file has no `main`).
3. Compare the output with the `// =>` comments.
   `writeln` prints a string without quotes, but quotes strings inside an array (`["a", "b"]`), prints a `double` with 6 significant digits, and an enum member by its name; where the docs show a literal, such as `"abc"` or `0.1`, check that the value is what the literal says, with `writefln("%.17g", x)` for a `double` if needed.
   Every warning and deprecation is a compile error with these flags, and students would meet it too: change the example so that it compiles cleanly, or explain the message in the docs.
   Where the docs say that something is a compile error, or that it throws, check that it is; to see an exception's class and message, catch it in `try { ... } catch (Throwable e) { writeln(typeid(e), ": ", e.msg); }`.
   Check such claims with values known only when the program runs as well as with literals: the compiler can treat a constant expression differently, for example rejecting an out-of-range index into a static array at compile time.

## Common slips

Reviews of the concepts on the Free Pascal, Fortran, Scheme and Ballerina tracks found these again and again, so avoid them while writing:

1. **A kind of value used before it is taught.**
   Strings, characters, arrays, structs and enums are the usual cases: they look familiar, but may not be up the concept's prerequisite chain.
   Check every example, and the exercise's data, against the chain; where a value cannot be avoided, say in one sentence what it is.
2. **Comparisons with other languages.**
   Name the languages, such as "C, Java and JavaScript", rather than "C-like languages", and check each claim for each language named.
   Check each language separately: D's `/` on integers truncates towards zero, as in C and Java, so `-7 / 2` is `-3`, but Python's `//` rounds down, to `-4`; and `-7 % 2` is `-1`, as in C and Java, but Python's `%` gives `1`.
3. **"Later", "comes later" or "a later concept".**
   Name the concept and link it, and check that its docs really cover the thing promised.
   If no concept covers it, say so (for example, "which this syllabus does not cover").
4. **A mention of another concept without a link**, such as "as in the Arrays concept", in concept docs or in an exercise's `hints.md`.
