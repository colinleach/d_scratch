# Hints

## General

- The book *Programming in D* has a chapter about [integers and arithmetic][ref-book-arithmetic].
- The [Numbers concept][concept-numbers] describes `cast` and comparisons.

## 1. Work out a denomination

- The sign of the product does not show whether it overflowed: it can wrap round to a positive number.
- [`core.checkedint`][ref-phobos-checkedint] has a function for multiplying.

## 2. Check whether an amount fits in an int

- Every integer type knows its smallest and largest value.

## 3. Work out the payroll

- Decide in which type the multiplication is done, not only where its result goes.

## 4. Number the next bank note

- Arithmetic on a `ubyte` gives an `int`.

## 5. Check whether someone can afford something

- Think about what happens to a negative `int` next to a `uint`.

[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[ref-book-arithmetic]: https://ddili.org/ders/d.en/arithmetic.html
[ref-phobos-checkedint]: https://dlang.org/phobos/core_checkedint.html
