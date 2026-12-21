# Design

## Goal

Teach the `integer-types` concept: the sizes of the integer types, and what happens at their limits.

## Learning objectives

- Choose a type large enough for a result.
- Use `.min` and `.max`.
- Detect overflow.
- Know about wrapping, promotion, and mixing signed with unsigned values.

## Out of scope

- `size_t`, which `about.md` covers.
- Turning numbers into text, which `type-conversion` and `string-formatting` teach.

## Concepts

- `integer-types`: the integer types and their limits.

## Prerequisites

- `strings`, and through it `arrays`, `loops` and the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/hyperinflation-hits-hyperia`.
  Its functions return strings, which would need conversions that are not yet taught, so these return numbers; tasks 2 to 5 are new.
- `cast` is explained in the introduction, ahead of `type-conversion`.
