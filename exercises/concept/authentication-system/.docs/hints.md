# Hints

## General

- The book *Programming in D* has a chapter about [`const` and `immutable`][ref-book-const].
- The [Associative Arrays concept][concept-associative-arrays] describes `.keys`, and how to sort them.

## 1. Allow reading a const system

- A method that can be called on a `const` object is marked so after its parameters.

## 2. Protect the admin

- The return type can say that what is referred to is `const`.

## 3. Protect the developers

- A qualifier with parentheses around the whole type covers the array and its values.

## 4. List the developers' names

- Get the keys, sort them, and then make an `immutable` copy.
- [`sort`][ref-phobos-sort] changes the array that it is given.

[concept-associative-arrays]: https://exercism.org/tracks/d/concepts/associative-arrays
[ref-book-const]: https://ddili.org/ders/d.en/const_and_immutable.html
[ref-phobos-sort]: https://dlang.org/phobos/std_algorithm_sorting.html#sort
