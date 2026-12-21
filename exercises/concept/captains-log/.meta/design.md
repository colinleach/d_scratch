# Design

## Goal

Teach the `randomness` concept: random numbers, choices and seeds.

## Learning objectives

- Generate random whole numbers and `double` values in a range.
- Choose and shuffle.
- Repeat a sequence with a seed.

## Out of scope

- Secure randomness.

## Concepts

- `randomness`: `std.random`.

## Prerequisites

- `string-formatting`, `slices`, for `.dup`, and `functions`, for `const` parameters, and through them the earlier concepts.

## Notes for maintainers

- Adapted from `julia/captains-log`; task 6 is new, for seeds.
- The tests run each function many times, and check what is always true; the chance of a correct solution failing is negligible.
- The tests of task 6 check that every face comes up, which a wrong range or a generator made for each roll does not pass.
