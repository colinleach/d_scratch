# Hints

## General

- The book *Programming in D* has a chapter about [arrays][ref-book-arrays], which includes arrays of arrays.
- The rows that you are given are `const`, so make a copy of a row with `.dup` before you put it into a new image.

## 1. Make a blank image

- `new` can make a grid of a given size in one step.

## 2. Copy an image

- Each row has to be copied, not only the list of rows.

## 3. Make the logo frown

- Start with a copy of the image.
- Take each replaced row from the original, so that no row is read after it has changed.
- As one row number goes up, the other goes down.

## 4. Put two stickers side by side

- Two arrays can be joined with `~`, as in the [Arrays concept][concept-arrays].
- The index of a row finds its partner.
- Start each new row with a copy of the left one, then append to it.

## 5. Count the dots in each column

- The column is the second index, so loop over the column numbers outside, and over the rows inside.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[ref-book-arrays]: https://ddili.org/ders/d.en/arrays.html
