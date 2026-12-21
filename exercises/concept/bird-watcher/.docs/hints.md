# Hints

## General

- The book *Programming in D* has a chapter about [arrays][ref-book-arrays].
- A [`foreach` loop][ref-book-foreach] can visit every element of an array, with or without its index.

## 1. Count all the birds

- Keep a running total in a variable, and add each day's count to it.

## 2. Count the birds in one week

- Work out which indexes the week covers, remembering that indexes start at 0 and weeks at 1.
- Compare the end of the week with the length of the array before reading any element.
- A `foreach` over a range of numbers, as in the [Loops concept][concept-loops], can visit just those indexes.

## 3. Check for a day without birds

- A `return` inside a loop ends the function as soon as the answer is known.
- The other answer is only known after the whole loop.

## 4. Fix a counting mistake

- Days 1, 3, 5 and 7 have indexes 0, 2, 4 and 6.
- The array that the function receives is its own copy, so it can be changed and returned.
- A `ref` loop variable changes the elements of the array.

[concept-loops]: https://exercism.org/tracks/d/concepts/loops
[ref-book-arrays]: https://ddili.org/ders/d.en/arrays.html
[ref-book-foreach]: https://ddili.org/ders/d.en/foreach.html
