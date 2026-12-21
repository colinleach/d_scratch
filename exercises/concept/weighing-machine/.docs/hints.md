# Hints

## General

- The book *Programming in D* has a chapter about [properties][ref-book-property].
- The [Classes concept][concept-classes] describes private fields and constructors.

## 1. Set the precision

- Keep the value in a private field, with a name that is not the name of the property.

## 2. Set the weight

- A `double` that is given no value does not start at 0.
- [`enforce`][ref-phobos-enforce] can check the value before it is kept.

## 3. Adjust for the tare

- A field can be given its starting value where it is declared.

## 4. Show the weight

- In a format string, `.*` takes the precision from the next value, before the number that it formats: see [`format`][ref-phobos-format].

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[ref-book-property]: https://ddili.org/ders/d.en/property.html
[ref-phobos-enforce]: https://dlang.org/phobos/std_exception.html#enforce
[ref-phobos-format]: https://dlang.org/phobos/std_format.html#format
