# Hints

## General

- The book *Programming in D* has a chapter about [function parameters][ref-book-parameters].

## 1. Estimate the preparation time

- The number of layers is the length of the array.
- The length is not an `int`, so it needs a `cast`, as in the [Numbers concept][concept-numbers].

## 2. Compute the amounts of noodles and sauce

- Loop over the layers, and check the name of each one.
- A `double` starts as `nan`, even as an `out` parameter, so give it a value before adding to it.

## 3. Add the secret ingredient

- The function sees the elements of the caller's array, so assigning to one is enough.
- `$` stands for the length of an array inside its square brackets.

## 4. Add a layer

- One operator appends an element to an array.
- The `ref` in the declaration lets the caller see the new length.

## 5. Scale the recipe

- The parameter cannot be changed, so build a new array, one amount at a time.
- Each new amount is the old one, multiplied by the number of portions and divided by 2.

[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[ref-book-parameters]: https://ddili.org/ders/d.en/function_parameters.html
