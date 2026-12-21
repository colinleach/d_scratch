# Hints

## General

- The book *Programming in D* has a chapter about [`switch` and `case`][ref-book-switch].

## 1. Calculate the value of a card

- A `switch` can compare a `string` with the name of each card.
- Cards with the same value can share their code.
- `default` takes care of every other card.

## 2. Decide what to do on the first turn

- Your function from task 1 gives the value of each card, including the dealer's.
- Work out the total first, then choose by it: [case ranges][ref-spec-switch] match a run of totals.
- Only one hand has a total of 22.
- Some totals also depend on the dealer's card, which an `if`, or the conditional operator from the [Conditionals concept][concept-conditionals], can test.

[concept-conditionals]: https://exercism.org/tracks/d/concepts/conditionals
[ref-book-switch]: https://ddili.org/ders/d.en/switch_case.html
[ref-spec-switch]: https://dlang.org/spec/statement.html#SwitchStatement
