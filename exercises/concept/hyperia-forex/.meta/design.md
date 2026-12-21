# Design

## Goal

Teach the `operator-overloading` concept: defining operators for a struct.

## Learning objectives

- Define equality with `opEquals` and ordering with `opCmp`.
- Define binary and unary operators with `opBinary` and `opUnary`.
- Define assignment operators with `opOpAssign`.

## Out of scope

- `opBinaryRight`, casts, indexing and the other operators.
- Rejecting amounts in different currencies, which needs `exceptions`.

## Concepts

- `operator-overloading`: the operator functions of a struct.

## Prerequisites

- `overloading`, and through it `structs`, `enums` and the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/hyperia-forex`.
  Its exceptions and conversions are left out; negation and `+=` are new, and the memo field gives `opEquals` something to do.
- The student declares every operator function, so each test is inside `static if (__traits(compiles, ...))`; `==` always compiles, so task 1 asserts that `opEquals` exists.
- The `static if`, `static assert` and template parameter syntax are used before `compile-time` and `templates` teach them, as the roadmap notes.
