# Design

## Goal

Teach the `numbers` concept: arithmetic with `int` and `double`, and converting between them.

## Learning objectives

- Use `int` and `double` for parameters, results and local variables.
- Divide, and know that `/` on two `int` values discards the fractional part.
- Mix `int` and `double` in an expression.
- Convert a `double` to an `int` with `cast(int)`.

## Out of scope

- Conditionals.
- Comparison operators, `std.math`, `^^`, `%`, `long`, `float` and `nan`: the introduction mentions them, but no task needs them.

## Concepts

- `numbers`: `int`, `double`, arithmetic and conversion.

## Prerequisites

- `booleans`, and through it `basics`.

## Notes for maintainers

- Task 5 is meant to be solved by subtracting the value of the bills.
  `%` also works on a `double`, and passes, but the concept teaches it only for integers.
- Comparisons are first practised by the `conditionals` exercise.
- The amounts in tasks 4 and 6 are never negative, so `cast(int)` and `floor` give the same result.
- The test values avoid results that fall exactly on a whole number of bills after a rounding error.
