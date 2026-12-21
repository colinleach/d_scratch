# Hints

## General

- The book *Programming in D* has a chapter about [classes][ref-book-class].
- The [Structs concept][concept-structs] describes constructors and `this`, which work in the same way in a class.

## 1. Create the Alien class

- A field can be given its starting value where it is declared.
- The constructor is named `this`.

## 2. Hit an alien

- Check the health before changing it.

## 3. Check whether an alien is alive

- A comparison is already a `bool`.

## 4. Teleport an alien

- A method can change the fields of its object.

## 5. Detect a collision

- Test for `null` with `is`, before reading the other alien's fields.
- Compare both coordinates.

## 6. Hit several aliens

- The array holds references, so hitting an element changes the caller's alien.

[concept-structs]: https://exercism.org/tracks/d/concepts/structs
[ref-book-class]: https://ddili.org/ders/d.en/class.html
