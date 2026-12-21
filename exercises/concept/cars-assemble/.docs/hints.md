# Hints

## General

- The book *Programming in D* has a chapter about the [`if` statement][ref-book-if].
- A function that you wrote for an earlier task can be called in a later one.

## 1. Calculate the success rate

- Each row of the table is one branch of a chain of [`if` and `else if`][ref-book-if].
- The conditions are tested from the top, so a later one can rely on the earlier ones being false.

## 2. Calculate the production rate per hour

- Start from the number of cars made at this speed, faulty or not.
- The success rate says which fraction of them work.

## 3. Calculate the number of working items per minute

- There are 60 minutes in an hour.
- The result must be an `int`: see the [Numbers concept][concept-numbers] for how to discard a fractional part.

[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[ref-book-if]: https://ddili.org/ders/d.en/if.html
