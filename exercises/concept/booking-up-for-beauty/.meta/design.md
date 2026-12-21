# Design

## Goal

Teach the `dates-times` concept: `std.datetime`.

## Learning objectives

- Parse ISO text into dates and times, and handle bad text.
- Compare dates, read their fields, and add durations.

## Out of scope

- `SysTime`, `TimeOfDay`, the current time and time zones.

## Concepts

- `dates-times`: `Date`, `DateTime` and `Duration`.

## Prerequisites

- `exceptions`, and through it the earlier concepts.

## Notes for maintainers

- Adapted from `julia/booking-up-for-beauty`.
- The input is ISO text, since splitting another format needs arrays, which are not a prerequisite.
- `now` and `year` are arguments, so that the tests do not depend on the day that they run.
- Month and day names are left out; tasks 2 and 5 are new.
