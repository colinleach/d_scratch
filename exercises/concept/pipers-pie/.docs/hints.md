# Hints

## General

- Wikipedia has an article about [recursion in programming][wiki-recursion].
- Start each function with its base case.

## 1. Factorial

- The factorial of a number is the number times the factorial of the one before.

## 2. Double factorial

- The next smaller problem is two steps down.
- Both odd and even numbers need to reach a base case.

## 3. Approximate pi

- The sum up to `lastTerm` is the last term plus the sum of the earlier ones.
- Your functions from tasks 1 and 2 give the two parts of a term.
- Dividing one `long` by another drops the fraction, as in the [Numbers concept][concept-numbers].

[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[wiki-recursion]: https://en.wikipedia.org/wiki/Recursion_(computer_science)
