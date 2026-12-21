# Hints

## General

- The book *Programming in D* has a section about default arguments, in [this chapter][ref-book-defaults].
- A default is written in the declaration of the function, not in its body.

## 1. Allow changing the preparation time

- Every layer takes the same time.
- Only the second parameter needs a default.

## 2. Allow changing the time in the oven

- The default of a `string` parameter is a string literal.
- A chain of `if` and `else if`, as in the [Conditionals concept][concept-conditionals], can compare the style with each name.

## 3. Split the leftovers

- Each container takes one unit of the weight away.
- Both numbers of containers need a default.

## 4. Share the leftovers

- Division of one `int` by another, and the remainder operator, give the two results, as in the [Numbers concept][concept-numbers].
- An `out` parameter needs no default: every call gives a variable for it.

## 5. Work out the total cooking time

- A call with the usual values can leave those arguments out.

[concept-conditionals]: https://exercism.org/tracks/d/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[ref-book-defaults]: https://ddili.org/ders/d.en/parameter_flexibility.html
