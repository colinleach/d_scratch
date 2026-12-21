# Hints

## General

- The book *Programming in D* has chapters about the [`while` loop][ref-book-while] and [`foreach`][ref-book-foreach].
- A function that you wrote for an earlier task can be called in a later one.

## 1. Calculate the interest rate

- A chain of `if` and `else if`, as in the [Conditionals concept][concept-conditionals], can test the limits one after another.
- Testing from the lowest limit upwards means that each condition needs only one comparison.

## 2. Calculate the interest

- The rate is a percentage, which is a number of hundredths.

## 3. Calculate the annual balance update

- The new balance is the old one with the interest added.

## 4. Calculate the balance after some years

- You know how many times to update the balance before the loop starts, so a [`foreach` over a range of numbers][ref-book-foreach] fits.
- Keep the balance in a variable, and replace its value on each run of the loop.

## 5. Calculate the years to reach the desired balance

- You do not know the number of years in advance, so use a [`while` loop][ref-book-while].
- Count the runs of the loop as you go.
- Check what happens when the loop's condition is false at the start.

[concept-conditionals]: https://exercism.org/tracks/d/concepts/conditionals
[ref-book-foreach]: https://ddili.org/ders/d.en/foreach.html
[ref-book-while]: https://ddili.org/ders/d.en/while.html
