# Hints

## General

- The book *Programming in D* has a chapter about [`enum`][ref-book-enum].

## 1. Give the log levels their numbers

- A member can be given a value in the declaration.
- Members that follow on from one another do not each need a value.

## 2. Parse the log level

- The code is always at the same place in the line, so a slice can take it out.
- A `switch` on a string, as in the [Switch Statements concept][concept-switch-statements], can choose the level.

## 3. Get the short code of a level

- A member of an enum can be used where an `int` is expected.

## 4. Get the level of a short code

- A `cast` turns a number into a `LogLevel`, but does not check it.
- Decide first whether the number belongs to a level.

## 5. Spot the problems

- Members can be compared with `<` and `>=`, by their values.

## 6. Escalate a log level

- The numbers have gaps, so adding one does not give the next level.
- A [`final switch`][ref-book-switch] makes sure that every level has a case.

[concept-switch-statements]: https://exercism.org/tracks/d/concepts/switch-statements
[ref-book-enum]: https://ddili.org/ders/d.en/enum.html
[ref-book-switch]: https://ddili.org/ders/d.en/switch_case.html
