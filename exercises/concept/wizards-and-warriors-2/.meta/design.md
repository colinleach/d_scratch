# Design

## Goal

Teach the `overloading` concept: several functions with one name.

## Learning objectives

- Overload a function by the types of its parameters.
- Overload a function by the number of its parameters.
- Overload a member function.
- Call one overload from another.

## Out of scope

- Ambiguity and overload resolution: the introduction mentions them, but no task needs them.
- Operator overloading.

## Concepts

- `overloading`: functions and member functions with the same name.

## Prerequisites

- `structs`, `enums` and `default-parameters`, and through them `strings` and the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/wizards-and-warriors-2`.
  Its descriptions include numbers, which would need `std.conv`, so these use strings only; task 6 is new, to overload a member function.
- The student declares every function, since declaring overloads is what the concept teaches, so each test is inside `static if (__traits(compiles, ...))`, with an `else` that says what to write.
- A function with the wrong return type gets the same message as a missing one.
- Task 5 may be solved with a default parameter instead of an overload.
