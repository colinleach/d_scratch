# D track scratch fork

A private hard fork of [exercism/d][upstream], the Exercism track for the [D programming language][dlang], used to develop a concept syllabus.
Upstream has 94 practice exercises, but no concepts or concept exercises.

Work goes directly on `main`.
There are no pull requests and no CI here.

## Layout

- `exercises/practice/`: the practice exercises, as upstream.
- `concepts/` and `exercises/concept/`: the concept syllabus, as it is written.
- `generators/`: the generator of practice exercises' tests, from canonical data.
- `docs/learning-path-development/`: the syllabus plan, `LEARNING_PATH_ROADMAP.md`, the concept tree generated from it, and `STATUS.md`.
- `.claude/skills/`: Claude Code skills for designing the syllabus, and for writing and reviewing concepts and concept exercises.
- `CLAUDE.md`: how the track and its tooling work, and the house style for docs.

## Setup

Install a D compiler and [DUB][dub], by following the [installation guide][install].
The test runner uses DMD 2.113.1.

## Exercises

Each exercise is a DUB package, with its tests in `unittest` blocks at the end of the student's own file, `source/<slug>.d` (with hyphens replaced by underscores):

```d
unittest
{
    immutable int allTestsEnabled = 0;

    // Year not divisible by 4 in common year
    assert(!isLeap(2015));

    static if (allTestsEnabled)
    {
        // Year divisible by 400 is leap year
        assert(isLeap(2000));
    }
}
```

The reference solution is `example/<slug>.d` (practice) or `.meta/exemplar.d` (concept).

## Verifying exercises

Check that one exercise's reference solution passes all its tests, or that every practice exercise's does:

```shell
bin/test-exercise exercises/practice/leap
bin/test-all-exercises -j 4
```

Run the real test runner in Docker:

```shell
bin/verify-exercises-in-docker leap
```

Run Exercism's linter on the track:

```shell
bin/fetch-configlet
bin/configlet lint
```

After changing the prerequisites of concept exercises, also run `bin/check-prerequisites`.

## Generating tests

Practice exercises with a `.meta/test_generator.py` have their tests generated from the canonical data:

```shell
generators/generate leap
generators/generate --all
```

## D icon

The D "Digital Mars" logo is owned by Digital Mars, Inc. Digital Mars, Inc. allows anyone to use, modify and redistribute the logo provided that the copyright holder is properly attributed. The original image is part of the D programming language "dlang.org" source repository, released under version 1.0 of the Boost Software License. We have modified the image, changing the colour scheme, to create the D icon for Exercism.

[upstream]: https://github.com/exercism/d
[dlang]: https://dlang.org/
[dub]: https://code.dlang.org/
[install]: https://dlang.org/download.html
