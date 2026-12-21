# Design

## Goal

Teach the `arrays` concept: reading and changing the elements of dynamic and static arrays.

## Learning objectives

- Loop over an array with `foreach`, with and without an index.
- Read elements by index, and use `.length`.
- Work with a static array, which is copied when passed to a function.
- Change elements in place.

## Out of scope

- Slicing, which belongs to the `slices` concept.
- `~` and `~=`: the introduction teaches them, but no task needs them.
- `std.algorithm` and ranges.

## Concepts

- `arrays`: dynamic and static arrays, indexing, `.length` and `foreach`.

## Prerequisites

- `loops`, which brings `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `go/bird-watcher`, with the four tasks of the Free Pascal fork.
- Task 4 takes an `int[7]`, so it practises a static array and returns a copy.
