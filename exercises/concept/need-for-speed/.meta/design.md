# Design

## Goal

Teach the `structs` concept: declaring a type with fields, a constructor and member functions.

## Learning objectives

- Declare fields, with default values.
- Write a constructor, using `this`.
- Write and call a member function.
- Know that a struct is a value, and pass it by `ref` to change the caller's.

## Out of scope

- Operator overloading, properties and `private` fields.

## Concepts

- `structs`: fields, constructors, member functions and value semantics.

## Prerequisites

- `functions`, and through it `arrays`, `loops` and the earlier concepts.

## Notes for maintainers

- Adapted from `go/need-for-speed`. The task `driveTrack` is new, to practise `ref`.
- The student writes the fields and the constructor, and the stub gives the method headers.
  The tests that use them are inside `static if`, on the enums `carIsDeclared` and `trackIsDeclared`, which check that they compile.
  Only tasks 1 and 2 need an `else` branch, since the tests stop at the first failure.
- `Car(5, 2)` also works as a struct literal, so `carIsDeclared` checks for the member `__ctor` to require a constructor.
- `strings` is not up the prerequisite chain, so the introduction says what a `string` is where it uses one.
