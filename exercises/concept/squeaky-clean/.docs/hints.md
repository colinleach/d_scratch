# Hints

## General

- The book *Programming in D* has a chapter about [characters][ref-book-characters].
- The module [`std.uni`][ref-phobos-std-uni] has functions for all Unicode characters, and [`std.ascii`][ref-phobos-std-ascii] for ASCII ones.
- The [Loops concept][concept-loops] describes `foreach` and `continue`.

## 1. Replace hyphens with underscores

- Compare the character with a character literal.
- There are only two possible results.

## 2. Find the characters to omit

- One library function tests for white space, and another for the digits `0` to `9`.

## 3. Convert camelCase to kebab-case

- Library functions test for a capital letter and give the small form.
- Start with an empty string, and append one or two characters to it.

## 4. Find the Greek lower case letters

- The small Greek letters have consecutive numbers, so two comparisons are enough.

## 5. Clean an identifier

- Loop over the identifier with a `dchar` loop variable.
- Append to the result what each character turns into, using your earlier functions.
- Think about the order of the functions, so that the hyphen added before a small letter is kept.

[concept-loops]: https://exercism.org/tracks/d/concepts/loops
[ref-book-characters]: https://ddili.org/ders/d.en/characters.html
[ref-phobos-std-ascii]: https://dlang.org/phobos/std_ascii.html
[ref-phobos-std-uni]: https://dlang.org/phobos/std_uni.html
