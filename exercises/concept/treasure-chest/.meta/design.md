# Design

## Goal

Teach the `templates` concept: code that works for many types.

## Learning objectives

- Write a struct template and function templates.
- Deduce a type parameter from the arguments.
- Limit a template with a constraint.

## Out of scope

- Value and alias parameters, and variadic templates.

## Concepts

- `templates`: function and struct templates, and constraints.

## Prerequisites

- `overloading`, and through it `structs`, `enums`, `default-parameters` and the earlier concepts.

## Notes for maintainers

- Adapted from `elm/treasure-chest`; `Maybe` becomes a `bool` and an `out` parameter, and tasks 3 and 4 are new.
- The student writes every template, so each test is inside `static if`.
- The guards test only that a name exists, not that a call compiles, so that a mistake inside a finished template shows the compiler's own message.
