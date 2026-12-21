# Hints

## General

- The book *Programming in D* has a chapter about [templates][ref-book-templates].
- The [Structs concept][concept-structs] describes struct literals, and the [Functions concept][concept-functions] describes `out` parameters.

## 1. Define the treasure chest

- The type parameter goes in parentheses after the name of the struct.

## 2. Unlock a chest

- The type parameter of the function can be part of the type of a parameter, as in `TreasureChest!T`.
- An `out` parameter is set to its initial value when the function starts.

## 3. Count copies in a pile

- Values of the same type can be compared with `==`.

## 4. Add up the value of a pile

- A constraint limits the types.
- A `double` that is not given a value starts as `nan`, so give the total a starting value.
- [`std.traits`][ref-phobos-traits] has a test for numbers.

[concept-functions]: https://exercism.org/tracks/d/concepts/functions
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
[ref-book-templates]: https://ddili.org/ders/d.en/templates.html
[ref-phobos-traits]: https://dlang.org/phobos/std_traits.html#isNumeric
