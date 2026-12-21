# Design

## Goal

Teach the `ufcs` concept: writing a call with its first argument before a dot, and chaining calls.

## Learning objectives

- Call a function with its first argument before a dot.
- Leave out empty parentheses.
- Chain calls, so that each works on the result of the one before.

## Out of scope

- Member functions, and their precedence over free functions, which needs `structs`.
- Ranges and `std.algorithm`.

## Concepts

- `ufcs`: uniform function call syntax and chaining.

## Prerequisites

- `functions` and `chars`, and through them `arrays`, `strings`, `loops` and the earlier concepts.

## Notes for maintainers

- Adapted from `julia/high-school-sweetheart` and the `initials` task of `elixir/high-school-sweetheart`.
- No test can require a way of writing a call: the introduction, instructions and hints encourage chaining, and the exemplar shows it.
- Some tests call functions with UFCS, so the student sees it in use.
- Accented names make task 2 use `dchar`, which is why `chars` is a prerequisite.
