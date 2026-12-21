# Design

## Goal

Teach the `properties` concept: getters and setters.

## Learning objectives

- Write a getter and a setter.
- Validate in a setter.
- Write a read-only property that is calculated.

## Out of scope

- `@property`.

## Concepts

- `properties`: functions used like fields.

## Prerequisites

- `classes`, and through it `exceptions`, `string-formatting` and the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/weighing-machine`; its validation and default-value tasks are merged into the tasks that introduce those properties.
- The student writes the fields and the constructor, and the stub gives the property headers, as for `classes`.
  Every test uses the constructor, so each block is inside `static if (machineIsDeclared)`; only task 1 needs an `else`.
