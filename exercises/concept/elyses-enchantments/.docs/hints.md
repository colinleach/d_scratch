# Hints

## General

- The book *Programming in D* has a chapter about [slices and other array features][ref-book-slices].
- `$` stands for the length of the array inside square brackets.
- The [Arrays concept][concept-arrays] describes indexing, `.length` and joining with `~`.

## 1. Retrieve a card from a stack

- Read the element at the position.

## 2. Exchange a card in the stack

- Changing an element of the array that you were given also changes the caller's array.
- Make a copy first, and change the copy.

## 3. Insert a card at the top of the stack

- One operator joins an element to an array.

## 4. Remove a card from the stack

- The result is made of the cards before the position and the cards after it.
- Each of those parts is a slice.

## 5. Remove the top card from the stack

- A single slice holds everything except the last element.

## 6. Insert a card at the bottom of the stack

- The joining operator works with the element on either side.

## 7. Remove a card from the bottom of the stack

- A single slice holds everything except the first element.

## 8. Check the size of the stack

- The array knows how many elements it has.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[ref-book-slices]: https://ddili.org/ders/d.en/slices.html
