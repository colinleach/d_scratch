# Design

## Goal

Teach the `functions` concept: `void` functions and the ways of passing parameters.

## Learning objectives

- Write a function that returns nothing.
- Give back several results through `out` parameters.
- Know that a function sees the elements of an array that it is given, and needs `ref` to change its length.
- Read a parameter that is `in`, without changing it.

## Out of scope

- Nested functions: the introduction teaches them, but no task needs them.
- Default arguments, which belong to the next concept.
- Slicing and `.dup`, from the `slices` concept.

## Concepts

- `functions`: `void`, `ref`, `out`, `in`, arrays as parameters, nested functions and early returns.

## Prerequisites

- `arrays`, which brings `loops`, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `go/lasagna-master`.
  Go's default preparation time is left out, since D has default arguments, which the next concept teaches.
  The task "add a layer" is new, to practise `ref`.
- `strings` is not a prerequisite, so the instructions say what a `string` is, and that `==` compares two.
- The stubs give every storage class, so the student reads them rather than choosing them.
