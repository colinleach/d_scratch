# Design

## Goal

Teach the `inheritance` concept: subclasses of a base class.

## Learning objectives

- Declare a subclass, with a constructor that calls `super`.
- Override methods, and call the base version.
- Use objects through the base type.
- Cast down.

## Out of scope

- `final`, and declaring abstract classes.

## Concepts

- `inheritance`: subclasses, overriding and polymorphism.

## Prerequisites

- `classes`, and through it the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/wizards-and-warriors`; tasks 3 and 4 are new.
- The student writes the subclasses, which the concept teaches, so the tests are inside `static if`.
  Task 1 defines its own vulnerable target, so that it does not need the wizard.
