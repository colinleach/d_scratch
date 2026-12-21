# Hints

## General

- The book *Programming in D* has a chapter about [type conversions][ref-book-cast].
- The [Strings concept][concept-strings] describes `.length` and indexing, which work on the digits of a number as text.

## 1. Add the numbers on the slot machine

- Turn each array into a number first.
- One way is to join the digits into a string, converting each one, and then to convert the whole string.
- The other is arithmetic: going through the digits from the left, each new digit moves the earlier ones one place along.

## 2. Recognize a lucky number

- The digits are easier to compare as text.
- Compare characters from the two ends, working towards the middle.

## 3. Check what the user typed

- Check for the empty string first.
- [`isNumeric`][ref-phobos-isnumeric] tells whether the input looks like a number.

## 4. Pay out whole coins

- A `double` does not become an `int` without being asked.

## 5. Announce the winnings

- Your functions from tasks 3 and 4 do most of the work.
- [`to`][ref-phobos-to] converts in both directions.

[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-book-cast]: https://ddili.org/ders/d.en/cast.html
[ref-phobos-isnumeric]: https://dlang.org/phobos/std_string.html#isNumeric
[ref-phobos-to]: https://dlang.org/phobos/std_conv.html#to
