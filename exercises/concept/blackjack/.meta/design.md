# Design

## Goal

Teach the `switch-statements` concept: choosing among many values with `switch`.

## Learning objectives

- Write a `switch` on a `string` and on an `int`.
- Give several values the same code.
- Match a run of numbers with a case range.
- Cover every other value with `default`.

## Out of scope

- `goto case`: the introduction mentions it, but no task needs it.
- `final switch`, which belongs to `enums`.
- Arrays of cards, and loops over them.

## Concepts

- `switch-statements`: `switch`, `case`, case ranges and `default`.

## Prerequisites

- `strings`, which brings `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `r/blackjack`, with its test hands, and a few more for the dealer's ten and for the total of 11.
- A solution written with `if` alone also passes: no test can require a `switch`.
- The dealer's "ace, face card or ten" is the same as a value of 10 or more.
