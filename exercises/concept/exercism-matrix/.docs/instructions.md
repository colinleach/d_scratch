# Instructions

A *dot matrix* is a picture made of dots on a grid.
You are going to make stickers of the Exercism logo, a smiling face.

An image is an `int[][]`, a list of rows, where 0 is blank and 1 is a dot.
Every row of an image has the same length, and there is always at least one row.

## 1. Make a blank image

Complete the `blankImage` function, which takes two `int` values, `rows` and `columns`, and returns an image of that size, with every element 0.

```d
blankImage(2, 3) // => [[0, 0, 0], [0, 0, 0]]
```

## 2. Copy an image

Complete the `copyImage` function, which takes a `const int[][]`, `image`, and returns a copy of it.
Changing the copy must not change the original, and changing the original must not change the copy.

```d
copyImage([[1, 0], [0, 1]]) // => [[1, 0], [0, 1]]
```

## 3. Make the logo frown

The mouth of the logo is made of some of its rows.
Putting those rows in the reverse order turns the smile into a frown.

Complete the `frown` function, which takes a `const int[][]`, `image`, and two `int` row numbers, `first` and `last`.
It returns a new image, in which the rows from `first` to `last`, both included, are in the reverse order, and the other rows are as before.
The image that was given does not change.

```d
frown([[1], [2], [3], [4]], 0, 2) // => [[3], [2], [1], [4]]
```

## 4. Put two stickers side by side

Complete the `sideBySide` function, which takes two images, `left` and `right`, each a `const int[][]`, with the same number of rows.
It returns a new image, in which each row is the row of `left` followed by the row of `right`.

```d
sideBySide([[1, 0], [0, 1]], [[2], [3]]) // => [[1, 0, 2], [0, 1, 3]]
```

## 5. Count the dots in each column

Dots can carry information too.

Complete the `columnCounts` function, which takes a `const int[][]`, `image`, of zeros and ones.
It returns a new image of the same size, in which each dot is replaced by the number of dots in its column.
Blank elements stay 0.

```d
columnCounts([[1, 1], [0, 1]]) // => [[1, 2], [0, 2]]
```
