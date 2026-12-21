# Design

## Goal

Teach the `classes` concept: objects that are shared by reference.

## Learning objectives

- Declare a class with public and private fields, and a constructor.
- Write methods that read and change an object.
- Know that a variable holds a reference, which may be `null`.

## Out of scope

- Inheritance, interfaces and properties.

## Concepts

- `classes`: class declarations, objects and references.

## Prerequisites

- `structs` and `exceptions`, and through them the earlier concepts.

## Notes for maintainers

- Adapted from `cpp/ellens-alien-game`; task 6 is new.
- The student writes the fields and the constructor, and the stub gives the method headers, as for `structs`.
  Every test uses them, so each block is inside `static if (alienIsDeclared)`; only task 1 needs an `else`.
