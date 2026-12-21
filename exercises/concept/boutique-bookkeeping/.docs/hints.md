# Hints

## General

- The book *Programming in D* has a chapter about [ranges][ref-book-ranges].
- The functions are in [`std.algorithm`][ref-phobos-algorithm] and [`std.array`][ref-phobos-array].

## 1. Sort the inventory by price

- Sorting changes an array, so sort a copy.
- The function that you give to `sort` compares the prices of two items.

## 2. Find the items with no price

- Keep only the values that pass a test, then make an array of them.
- The inventory is `const`, and so are the items in a range over it: work on a `.dup` to get an `Item[]`.

## 3. Count the expensive items

- One function counts the values that satisfy a test.

## 4. Find the cheapest item

- One function finds the smallest element, and can be told what to compare.

## 5. Add up the prices

- First turn the range of items into a range of prices.

## 6. Make the price tags

- Leave out the items without a price before making the tags.
- [`format`][ref-phobos-format] builds each tag, as in the [String Formatting concept][concept-string-formatting].

[concept-string-formatting]: https://exercism.org/tracks/d/concepts/string-formatting
[ref-book-ranges]: https://ddili.org/ders/d.en/ranges.html
[ref-phobos-algorithm]: https://dlang.org/phobos/std_algorithm.html
[ref-phobos-array]: https://dlang.org/phobos/std_array.html#array
[ref-phobos-format]: https://dlang.org/phobos/std_format.html#format
