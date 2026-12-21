# Hints

## General

- The Phobos module [`std.string`][ref-phobos-std-string] has many functions for strings.
- A [slice][ref-book-slices] takes out part of a string.
- A function that you wrote for an earlier task can be called in a later one.

## 1. Get the log level from a log line

- The level is between the square brackets.
- It always starts at the same place, but where it ends depends on the level: [`indexOf`][ref-phobos-indexof] can find the closing bracket.

## 2. Get the message from a log line

- The message comes after the first colon.
- One function in [`std.string`][ref-phobos-std-string] removes white space from both ends of a string.

## 3. Reformat a log line

- Build the result by joining strings, using your functions from tasks 1 and 2.
- [`std.uni`][ref-phobos-std-uni] has a function that changes text to small letters.

## 4. Convert to the short format

- Choose the number with `if`, as in the [Conditionals concept][concept-conditionals], by comparing the level with `==`.
- The number in the result is text, so write it as a string, in double quotes: `~` does not turn an `int` into its digits.
- Another function of your own can make the code clearer.

## 5. Convert back to the long format

- The first character of the short line tells you the level: `startsWith` can test for it.
- The message starts after the number and the colon, which always take the same space.

[concept-conditionals]: https://exercism.org/tracks/d/concepts/conditionals
[ref-book-slices]: https://ddili.org/ders/d.en/slices.html
[ref-phobos-indexof]: https://dlang.org/phobos/std_string.html#indexOf
[ref-phobos-std-string]: https://dlang.org/phobos/std_string.html
[ref-phobos-std-uni]: https://dlang.org/phobos/std_uni.html
