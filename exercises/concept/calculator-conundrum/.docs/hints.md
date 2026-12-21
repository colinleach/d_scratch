# Hints

## General

- The book *Programming in D* has chapters about [exceptions][ref-book-exceptions] and [`scope`][ref-book-scope].

## 1. Calculate

- A `switch` on the operation, as in the [Switch Statements concept][concept-switch-statements], can choose what to do.
- The [String Formatting concept][concept-string-formatting] shows how to build the result.

## 2. Refuse other operations

- The cases that are not operations can throw.
- The message can be joined together with `~`.

## 3. Refuse to divide by zero

- [`enforce`][ref-phobos-enforce] checks a condition and throws in one step.

## 4. Report the problem

- Call `calculate` inside a `try` block.

## 5. Count the failures

- Something must happen only when the function ends with an exception.

[concept-string-formatting]: https://exercism.org/tracks/d/concepts/string-formatting
[concept-switch-statements]: https://exercism.org/tracks/d/concepts/switch-statements
[ref-book-exceptions]: https://ddili.org/ders/d.en/exceptions.html
[ref-book-scope]: https://ddili.org/ders/d.en/scope.html
[ref-phobos-enforce]: https://dlang.org/phobos/std_exception.html#enforce
