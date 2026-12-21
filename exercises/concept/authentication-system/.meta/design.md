# Design

## Goal

Teach the `immutability` concept: stopping callers from changing data.

## Learning objectives

- Mark methods `const`.
- Return data that cannot be changed.
- Know the difference between `const(T)[]` and a `const` array.

## Out of scope

- `inout` and `shared`.

## Concepts

- `immutability`: `const` and `immutable`.

## Prerequisites

- `classes` and `associative-arrays`, and through them the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/authentication-system`.
- The student changes the method headers. The tests check with `__traits(compiles, ...)`, at run time, so that each failure has a message.
