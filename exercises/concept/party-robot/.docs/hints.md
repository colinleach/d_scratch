# Hints

## General

- The book *Programming in D* has a chapter about [formatted output][ref-book-format].
- Both [`format`][ref-phobos-format] and [`text`][ref-phobos-text] build a string.
- The [Strings concept][concept-strings] describes escape sequences such as `\n`, and joining with `~`.

## 1. Welcome a guest

- Only one part of the message changes from guest to guest.

## 2. Wish a happy birthday

- There is a specifier for text, and one for a whole number.

## 3. Give directions

- Your function from task 1 gives the first line.
- A width, with a `0` in front of it, adds zeros to a number.
- A precision rounds the distance.

## 4. Make a place card

- A width pads a value, and a `-` changes the side that is padded.

## 5. Announce the birthday fund

- A character between the `%` and the letter groups the digits.

[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-book-format]: https://ddili.org/ders/d.en/formatted_output.html
[ref-phobos-format]: https://dlang.org/phobos/std_format.html#format
[ref-phobos-text]: https://dlang.org/phobos/std_conv.html#text
