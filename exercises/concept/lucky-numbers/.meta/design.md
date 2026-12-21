# Design

## Goal

Teach the `type-conversion` concept: moving values between strings and numbers.

## Learning objectives

- Convert between numbers and strings with `to`.
- Convert a `double` to an `int`.
- Check a string before converting it.

## Out of scope

- Catching `ConvException`, which needs `exceptions`.

## Concepts

- `type-conversion`: implicit conversions, `cast`, `to` and `isNumeric`.

## Prerequisites

- `arrays` and `strings`, and through them the earlier concepts.

## Notes for maintainers

- Adapted from `javascript/lucky-numbers`; tasks 4 and 5 are new, to practise `cast` and number-to-string conversion.
- `isNumeric` accepts some strings that `to!double` does not, such as `5L`; no test or instruction uses them.
