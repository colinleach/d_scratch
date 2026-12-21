# Design

## Goal

Teach the `default-parameters` concept: giving parameters default values, and leaving arguments out.

## Learning objectives

- Give a parameter a default value in a declaration.
- Give several parameters defaults.
- Call a function with and without the arguments that have defaults.

## Out of scope

- Named arguments: the introduction mentions them, but no task needs them.
- Overloading.

## Concepts

- `default-parameters`: default values and the calls that use them.

## Prerequisites

- `functions`, which brings `arrays`, `loops`, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `common-lisp/lillys-lasagna-leftovers`, with the tasks of the Free Pascal fork.
- Unlike other exercises, the stubs are not complete: they leave out the default values, which the student writes.
  A call that leaves out an argument would then not compile, and fail every task, so each such call is inside `static if (__traits(compiles, ...))`, with an `else` branch that fails with a message naming the parameter.
- The student reads this `static if` code without having been taught it; the instructions explain its message.
- `strings` is not a prerequisite, so the instructions say what a `string` is, and that `==` compares two.
