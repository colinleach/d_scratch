# Design

## Goal

Teach the `interfaces` concept: what unrelated classes can do in common.

## Learning objectives

- Declare the methods of an interface, and implement it.
- Use objects through an interface.
- Implement several interfaces, and test for one with `cast`.
- Order objects with `opCmp`.

## Out of scope

- Interfaces that extend other interfaces.

## Concepts

- `interfaces`: declaring and implementing interfaces.

## Prerequisites

- `inheritance`, and `slices`, for `.dup`, and through them the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/remote-control-competition`; tasks 2, 3 and 5 are new.
- The interfaces are declared empty, so that the function headers that name them compile.
  The stub gives the method headers of the classes, as for `classes`.
