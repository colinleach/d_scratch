# Design

## Goal

Teach the `higher-order-functions` concept: functions as values.

## Learning objectives

- Call a function that was passed as a parameter.
- Write lambdas.
- Return a closure.

## Out of scope

- `std.algorithm`, which `ranges` teaches.
- Function pointers: the introduction mentions them, but no task needs them.

## Concepts

- `higher-order-functions`: delegates, lambdas and closures.

## Prerequisites

- `multi-dimensional-arrays`, and through it `functions`, `slices` and the earlier concepts.

## Notes for maintainers

- Adapted from `julia/cheese-club`, with the general functions of the Free Pascal fork; task 5 is new.
- The parameters are delegates, so that lambdas of either kind can be given to them.
