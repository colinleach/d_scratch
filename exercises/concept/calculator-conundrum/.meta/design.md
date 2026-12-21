# Design

## Goal

Teach the `exceptions` concept: throwing, catching and cleaning up.

## Learning objectives

- Throw an exception with a message.
- Catch an exception, and read its message.
- Run code however a block ends.

## Out of scope

- Exception classes of your own, which need `classes`.

## Concepts

- `exceptions`: `throw`, `enforce`, `try`, `catch`, `finally` and scope guards.

## Prerequisites

- `string-formatting`, `switch-statements`, and `functions`, for `ref`, and through them the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/calculator-conundrum`; task 5 is new.
- Integer division by zero is not an exception in D, so task 3 asks for a check.
- Tasks 2 and 3 extend `calculate` rather than adding functions; the tests of the earlier tasks still pass before they are done.
- Task 5 counts only the failures, because counting every attempt needs no scope guard.
