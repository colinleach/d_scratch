# Design

## Goal

Teach the `booleans` concept: the `bool` type and the logical operators.

## Learning objectives

- Know that `bool` has the values `true` and `false`.
- Take `bool` parameters, and return a `bool`.
- Use `!`, `&&` and `||`.
- Combine several operators in one expression, using parentheses where the grouping matters.

## Out of scope

- Comparison operators, which belong to the `numbers` concept.
- Conditionals.
- `&` and `|`, which belong to the `bitwise-operations` concept.

## Concepts

- `booleans`: the `bool` type and logical operators.

## Prerequisites

- `basics`: functions, parameters and `return`.

## Notes for maintainers

- No task needs short-circuit evaluation, since no operand has an effect: it is taught, but not practised.
- The tests cover every combination of arguments, so any wrong expression fails.
- Nothing stops a student using `if`, or `==` on `bool` values, neither of which has been taught.
- The parameter names say what `true` means, such as `knightIsAwake`.
