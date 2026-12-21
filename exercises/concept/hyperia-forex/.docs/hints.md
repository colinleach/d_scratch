# Hints

## General

- The book *Programming in D* has a chapter about [operator overloading][ref-book-operators].
- Each operator function is a member of the struct, so it goes inside the braces.

## 1. Test amounts for equality

- The function is called `opEquals`.
- Two strings can be compared with `==`.

## 2. Compare amounts

- One function, `opCmp`, serves all four operators.
- Only the sign of its result matters.

## 3. Add and subtract amounts

- One `opBinary` can serve both operators, with `static if` choosing between them.
- A struct literal can leave out the last fields.

## 4. Multiply an amount

- This is a second `opBinary`, whose parameter is not a `CurrencyAmount`: see the [Overloading concept][concept-overloading].
- A condition after the parameters keeps each `opBinary` to its own operators.

## 5. Negate an amount

- The function is called `opUnary`, and it has no parameters.

## 6. Change an amount

- The function is called `opOpAssign`.
- It changes the fields of the value itself, so it cannot be `const`.

[concept-overloading]: https://exercism.org/tracks/d/concepts/overloading
[ref-book-operators]: https://ddili.org/ders/d.en/operator_overloading.html
