# Hints

## General

- The book *Programming in D* has a chapter about [associative arrays][ref-book-aa].
- The [Functions concept][concept-functions] describes `ref` and `const` parameters.

## 1. Store the units of measurement

- An associative array can be written as a literal, with `key: value` pairs.

## 2. Create a new bill

- An associative array that is given no value is already empty.

## 3. Add an item to the bill

- One operator tells whether a key is present.
- Adding to a key that is not there starts from 0.

## 4. Remove an item from the bill

- Check every reason to refuse before changing the bill.
- `remove` takes a key out.

## 5. Look up the quantity of an item

- There is a way to give a value to use when a key is missing.

## 6. Count everything on the bill

- `foreach` can visit the values of an associative array.

## 7. List the items in order

- Take an array of the keys, then sort it with [`sort`][ref-phobos-sort].

[concept-functions]: https://exercism.org/tracks/d/concepts/functions
[ref-book-aa]: https://ddili.org/ders/d.en/aa.html
[ref-phobos-sort]: https://dlang.org/phobos/std_algorithm_sorting.html#sort
