# Design

## Goal

Teach the `basics` concept: enough D to understand the structure of an Exercism exercise, and to complete its functions.

## Learning objectives

- Read a function declaration: its return type, name and typed parameters.
- Write a function body that returns the value of an expression.
- Use `+`, `-` and `*` on `int` values.
- Call a function from inside another function.
- Name a value that never changes, with `enum` or `immutable`.
- Replace an `assert(false, ...)` placeholder with working code.

## Out of scope

- Division and `%`, floating-point numbers and comparisons, which belong to the `numbers` concept.
- Booleans and conditionals.
- Strings, beyond the placeholder's message.
- `import`, `main` and writing `unittest` blocks, which the concept's `about.md` covers but no task needs.

## Concepts

- `basics`: modules, functions, `int` values, constants and simple arithmetic.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- The stub declares every function, so writing a declaration from scratch is left to later exercises.
- Naming a constant is encouraged by the hints and shown by the exemplar, but no test can require it.
- Local variables and `auto` are taught, and are optional in every task.
- The expected oven time is 40 minutes, as on most tracks; `julia/lasagna` uses 60.
