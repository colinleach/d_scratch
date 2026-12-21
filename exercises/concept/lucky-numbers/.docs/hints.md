# Hints

## General

- The book *Programming in D* has a chapter about [type conversions][ref-book-cast].

## 1. Add the numbers on the slot machine

- Turn each array into a number first.
- Going through the digits from the left, each new digit moves the earlier ones one place along.

## 2. Recognize a lucky number

- The digits are easier to compare as text.
- Compare characters from the two ends, working towards the middle.

## 3. Check what the user typed

- Check for the empty string first.
- [`isNumeric`][ref-phobos-isnumeric] tells whether it is safe to convert the input.

## 4. Pay out whole coins

- A `double` does not become an `int` without being asked.

## 5. Announce the winnings

- Your functions from tasks 3 and 4 do most of the work.
- [`to`][ref-phobos-to] converts in both directions.

[ref-book-cast]: https://ddili.org/ders/d.en/cast.html
[ref-phobos-isnumeric]: https://dlang.org/phobos/std_string.html#isNumeric
[ref-phobos-to]: https://dlang.org/phobos/std_conv.html#to
