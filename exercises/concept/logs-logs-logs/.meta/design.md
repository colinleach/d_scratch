# Design

## Goal

Teach the `enums` concept: named values, their numbers, and `final switch`.

## Learning objectives

- Give the members of an enum their values.
- Use members as values, compare them, and convert them to and from `int`.
- Choose by member with `final switch`.

## Out of scope

- `.min`, `.max`, `.init` and manifest constants: the introduction mentions the first three, but no task needs them.
- Converting numbers to strings, which belongs to `type-conversion`.
- Looping over the members with `EnumMembers`.

## Concepts

- `enums`: enum types, base values, conversion and `final switch`.

## Prerequisites

- `switch-statements`, which brings `strings`, `conditionals` and the earlier concepts.

## Notes for maintainers

- Adapted from `csharp/logs-logs-logs`, with the problem and escalation tasks of the Free Pascal fork.
- The stub names the members, so that everything compiles, and leaves their values for the student to write in task 1.
- The C# task that builds a short log line needs a number turned into a string, so tasks 3 and 4 convert between levels and numbers instead.
