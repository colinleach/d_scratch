# Hints

## General

- The book *Programming in D* has chapters about [contracts][ref-book-contracts] and [invariants][ref-book-invariant].

## 1. Rig a harness

- A contract goes between the header of the function and its body.

## 2. Work out the spare capacity

- A function can have more than one `in` contract.
- An `out` contract can give a name to the result.

## 3. Work out how full it is

- Multiply before you divide.

## 4. Keep the harness rated

- The `invariant` block goes inside the struct, and uses `assert`.

[ref-book-contracts]: https://ddili.org/ders/d.en/contracts.html
[ref-book-invariant]: https://ddili.org/ders/d.en/invariant.html
