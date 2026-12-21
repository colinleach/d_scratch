# Design

## Goal

Teach the `associative-arrays` concept: looking up values by key.

## Learning objectives

- Write an associative array literal.
- Add, change and remove entries.
- Test for a key, and give a default for a missing one.
- Loop over the values, and sort the keys.

## Out of scope

- `byKey` and `byValue`.

## Concepts

- `associative-arrays`: building and reading associative arrays.

## Prerequisites

- `loops` and `strings`, and through them `arrays` and the earlier concepts.

## Notes for maintainers

- Adapted from `go/gross-store`; tasks 6 and 7 are new, to practise `foreach` and `keys`.
- The stub passes the bill as `ref`, since adding to an empty associative array passed by value does not change the caller's.
