# Hints

## General

- The book *Programming in D* has a chapter about [UFCS][ref-book-ufcs].
- Each task can use the functions of the tasks before it.

## 1. Clean up a name

- The module `std.array` has a function, [`replace`][ref-phobos-replace], that changes every copy of one string into another.
- One function from the [Strings concept][concept-strings] removes white space from both ends.

## 2. Get the first letter of a name

- A letter with an accent takes more than one `char`, so a slice of one `char` is not enough.
- Loop over the cleaned up name with a `dchar`, as in the [Chars concept][concept-chars], and stop after the first one.

## 3. Format the first letter as an initial

- `std.uni` has a function that changes a whole string to capitals.

## 4. Get the initials of a full name

- Find the space, and slice the name on each side of it.

## 5. Put the initials inside the hearts

- Join the parts, taking care with the spaces.
- A heart can be typed or copied straight into a string literal.

[concept-chars]: https://exercism.org/tracks/d/concepts/chars
[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-book-ufcs]: https://ddili.org/ders/d.en/ufcs.html
[ref-phobos-replace]: https://dlang.org/phobos/std_array.html#replace
