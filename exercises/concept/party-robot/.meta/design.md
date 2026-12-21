# Design

## Goal

Teach the `string-formatting` concept: building messages from values.

## Learning objectives

- Put strings and numbers into a message with `format` or `text`.
- Set a width, zero padding, left alignment and precision.
- Group the digits of a number.

## Out of scope

- `format!`, positional arguments and the other specifiers.
- `writefln`, which prints rather than returning a value; the introduction mentions it.

## Concepts

- `string-formatting`: `format`, its specifiers, and `text`.

## Prerequisites

- `strings`, and through it `chars`, `arrays` and the earlier concepts.

## Notes for maintainers

- Adapted from `go/party-robot`; tasks 4 and 5 are new, to practise alignment and digit grouping.
- No test can require `format` or `text`: a welcome joined with `~` also passes task 1.
