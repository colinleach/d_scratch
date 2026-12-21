# Design

## Goal

Teach the `contracts` concept: stating what functions need and promise.

## Learning objectives

- Write `in` and `out` contracts.
- Write an `invariant`.

## Out of scope

- The long form of contracts, with `do`.

## Concepts

- `contracts`: `in`, `out` and `invariant`.

## Prerequisites

- `structs` and `exceptions`, and through them the earlier concepts.

## Notes for maintainers

- Adapted from `sather/safety-harness`; `derate` is new, to give the invariant something to guard.
- The tests expect an `AssertError` for a broken `in` contract or invariant.
  A correct function never breaks its `out` contract, so no test can tell whether it is there.
- A load over the limit also breaks the `out` contract of `spareCapacity`, so the test passes if either contract is there.
