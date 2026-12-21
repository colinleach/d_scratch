# Design

## Goal

Teach the `loops` concept: repeating a calculation with `while` and `foreach`.

## Learning objectives

- Repeat a block a known number of times with `foreach` over a range.
- Repeat a block until a condition is false, with `while`.
- Change a variable inside a loop, and count with `++`.

## Out of scope

- `for`, `do ... while`, `break` and `continue`: the introduction teaches them, but no task needs them.
- Arrays, and `foreach` over their elements.

## Concepts

- `loops`: `while`, `foreach` over a range, and changing variables.

## Prerequisites

- `conditionals`, which brings `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `csharp/interest-is-interesting`, with the task "balance after some years" of the Free Pascal fork, which practises a loop with a known number of runs.
- C# uses `decimal`; D has no such type, so balances are `double`, and results are compared with `isClose`.
- The tests for task 5 avoid balances that land within rounding error of the target.
- The example for task 4 shows the result with six significant digits, as `writeln` prints it.
