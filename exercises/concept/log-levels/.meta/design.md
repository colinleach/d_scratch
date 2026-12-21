# Design

## Goal

Teach the `strings` concept: slicing, joining and comparing strings, and the library functions that search and convert them.

## Learning objectives

- Find a substring with `indexOf`, and take part of a string with a slice.
- Remove white space with `strip`, and change case with `toLower`.
- Join strings with `~`.
- Compare strings with `==`, or test how a string begins.
- Import functions from the standard library.

## Out of scope

- Characters, from the `chars` concept, and text that is not ASCII.
- Loops.
- Converting between strings and numbers, from the `type-conversion` concept.
- `format`, from the `string-formatting` concept.
- Ordering strings with `<`.

## Concepts

- `strings`: the `string` type, slices, joining and library functions.

## Prerequisites

- `conditionals`, which brings `numbers`, `booleans` and `basics`: tasks 4 and 5 map levels to numbers with `if`.

## Notes for maintainers

- Adapted from `julia/log-levels`, with the short and long formats of the Free Pascal and Ballerina forks.
- The test "the message names another level" catches a solution that searches the whole line for `INFO`.
- The exemplar has helper functions after the functions that call them, which D allows.
