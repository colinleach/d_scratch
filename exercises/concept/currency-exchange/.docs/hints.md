# Hints

## General

- The book *Programming in D* has chapters about [arithmetic][ref-book-arithmetic] and [floating-point types][ref-book-floating-point].
- A function that you wrote for an earlier task can be called in a later one.
- The [Booleans concept][concept-booleans] describes the values that comparisons give.

## 1. Estimate the value after exchange

- Each unit of foreign currency costs the exchange rate, so find how many times the rate fits into the budget.

## 2. Calculate the money left after an exchange

- What is left is the difference between what you had and what was taken.

## 3. Calculate the value of the bills

- Every bill has the same value, so this is a single multiplication.

## 4. Calculate the number of bills

- Divide the amount by the value of one bill, then discard the fractional part.
- The result has to be an `int`, so look at how a [`cast`][ref-book-cast] works.

## 5. Calculate the leftover amount

- The leftover is the amount minus the value of the whole bills.
- Your functions from tasks 3 and 4 can find that value.

## 6. Calculate the value after exchange

- First work out the rate including the fee.
- A percentage is a number of hundredths: be careful when you divide an `int` by another `int`.
- Then your functions from tasks 1, 4 and 3 do the rest, one after another.

[concept-booleans]: https://exercism.org/tracks/d/concepts/booleans
[ref-book-arithmetic]: https://ddili.org/ders/d.en/arithmetic.html
[ref-book-cast]: https://ddili.org/ders/d.en/cast.html
[ref-book-floating-point]: https://ddili.org/ders/d.en/floating_point.html
