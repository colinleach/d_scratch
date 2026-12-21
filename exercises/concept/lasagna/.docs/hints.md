# Hints

## General

- The book *Programming in D* has a chapter about [functions][ref-book-functions].
- Each function needs a [`return` statement][ref-spec-return], which gives its result.
- The tests stop at the first function that still has its placeholder, and the message names it.
- The [Basics concept][concept-basics] shows a function that calls another one.

## 1. Define the expected oven time in minutes

- The function only has to give back a number that never changes.
- A [named constant][ref-spec-enum] can make it clearer what the number means.

## 2. Calculate the preparation time in minutes

- Every layer takes the same time, so [multiply][ref-book-arithmetic].
- The number of layers is the function's parameter.

## 3. Calculate the remaining oven time in minutes

- [Subtract][ref-book-arithmetic] the time already spent from the expected time.
- You can call the function from task 1, rather than writing the same number again.

## 4. Calculate the total working time in minutes

- The total has two parts, which you [add][ref-book-arithmetic] together.
- You already have a function that works out one of the parts.

[concept-basics]: https://exercism.org/tracks/d/concepts/basics
[ref-book-arithmetic]: https://ddili.org/ders/d.en/arithmetic.html
[ref-book-functions]: https://ddili.org/ders/d.en/functions.html
[ref-spec-enum]: https://dlang.org/spec/enum.html#manifest_constants
[ref-spec-return]: https://dlang.org/spec/statement.html#return-statement
