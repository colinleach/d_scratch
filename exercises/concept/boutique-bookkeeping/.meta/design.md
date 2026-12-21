# Design

## Goal

Teach the `ranges` concept: working on sequences with `std.algorithm`.

## Learning objectives

- Filter, map, count, sum and find with range functions.
- Sort a copy of an array.
- Turn a lazy range into an array.

## Out of scope

- Writing a range type.

## Concepts

- `ranges`: ranges, algorithms, laziness and pipelines.

## Prerequisites

- `higher-order-functions`, `structs`, `ufcs` and `string-formatting`.

## Notes for maintainers

- Adapted from `factor/boutique-bookkeeping`; a missing price is 0 here.
- No test can require the range functions: loops also pass.
