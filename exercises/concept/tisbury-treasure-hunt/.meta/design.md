# Design

## Goal

Teach the `tuples` concept: grouping values with `Tuple`.

## Learning objectives

- Read the fields of a tuple.
- Make a tuple.
- Compare tuples.
- Pass the elements of a tuple on with `.expand`.

## Out of scope

- Declaring new tuple types: the stub declares those that the tests use.

## Concepts

- `tuples`: `std.typecons.Tuple`.

## Prerequisites

- `string-formatting` and `arrays`, and through them `strings` and the earlier concepts.

## Notes for maintainers

- Adapted from `julia/tisbury-treasure-hunt`.
  Its empty tuple for records that do not match becomes `Record.init`; task 5 is new, to practise `.expand`.
- `chars` is not a prerequisite, so the instructions say what a `char` is.
