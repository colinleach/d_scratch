# Design

## Goal

Teach the `chars` concept: testing and changing single characters, and building a string from them.

## Learning objectives

- Use `dchar` for a character that may not be ASCII, and compare characters.
- Use functions from `std.uni` and `std.ascii`.
- Loop over a string by `dchar`.
- Build a string with `~=`.

## Out of scope

- `wchar`, and arithmetic on characters: the introduction mentions them, but no task needs them.
- Regular expressions.

## Concepts

- `chars`: character types, comparisons, library functions and building strings.

## Prerequisites

- `strings` and `loops`.

## Notes for maintainers

- Adapted from `julia/squeaky-clean`, where each task changes the same `transform` function.
  Here each task adds a function, and the last one combines them, so that no task changes an earlier one.
- Julia's tasks for white space and digits are merged into `shouldOmit`.
- `isDigit` is in `std.ascii` only, and importing the same name from `std.ascii` and `std.uni` is a compile error when it is used.
