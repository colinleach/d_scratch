# Design

## Goal

Teach the `slices` concept: taking parts of an array, and knowing when memory is shared.

## Learning objectives

- Take part of an array with a slice, using `$`.
- Know that slices share memory, and copy with `.dup` before changing.
- Build new arrays from slices and elements with `~`.

## Out of scope

- `.idup`, and what `~=` does to shared memory.
- `std.algorithm`'s `remove`: the introduction mentions it, and using it on a copy also works.
- Ranges.

## Concepts

- `slices`: slicing, shared memory, `.dup` and `~`.

## Prerequisites

- `arrays`, which brings `loops`, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/elyses-enchantments`, with the rule of the Free Pascal fork that the stack given is not changed.
- The tests for tasks 2 and 4 check that rule; the other tasks cannot change the stack with ordinary code.
