# Hints

## General

- The book *Programming in D* has a chapter about [interfaces][ref-book-interface].
- The [Inheritance concept][concept-inheritance] describes `override`, and `cast` on objects.

## 1. Share an interface

- The interface lists only the headers of the methods.
- A class names the interfaces that it implements after a colon.

## 2. Race a car

- The function can use any method of the interface.

## 3. Add up the distances

- The kind of each car does not matter.

## 4. Rank the production cars

- The other object arrives as an `Object`, and has to be cast.
- [`sort`][ref-phobos-sort] uses `opCmp`, and changes the array that it is given.
- Copy the array first, so that the one that was given does not change.

## 5. Name the cars

- A class can implement a second interface, with a comma.
- A `cast` to an interface gives `null` for an object that does not implement it.

[concept-inheritance]: https://exercism.org/tracks/d/concepts/inheritance
[ref-book-interface]: https://ddili.org/ders/d.en/interface.html
[ref-phobos-sort]: https://dlang.org/phobos/std_algorithm_sorting.html#sort
