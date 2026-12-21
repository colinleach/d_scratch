# Hints

## General

- The book *Programming in D* has a chapter about [function pointers, delegates and lambdas][ref-book-lambda].
- A function parameter is called in the same way as any function.
- The [Arrays concept][concept-arrays] describes `foreach`, and appending with `~=`.

## 1. Classify customers

- One rating that fails the test settles the answer.
- For `isEmphatic`, the test is a lambda that accepts two values.

## 2. Pick out the emphatic customers

- Build a new list, adding each customer that passes.
- A named function cannot be given as a `delegate`, but a lambda can call it.

## 3. Change ratings to binary

- The result has one element for each rating.
- The lambda for `toBinary` needs only to choose between two numbers.

## 4. Make a matrix of ratings

- One of your functions already does the work for one customer.

## 5. Make a rating test

- Return a lambda that uses the parameter of `atLeast`.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[ref-book-lambda]: https://ddili.org/ders/d.en/lambda.html
