# Hints

## General

- The book *Programming in D* has a chapter about [inheritance][ref-book-inheritance].
- The [Classes concept][concept-classes] describes constructors, and how a variable refers to an object.

## 1. Create the Warrior class

- The subclass needs a constructor that passes the name on.
- Every method that replaces one of the base class is marked `override`.
- The base class's version of a method can still be called.

## 2. Create the Wizard class

- A field can remember whether a spell is prepared.

## 3. Add up the damage

- Each attacker knows how to work out its own damage, whatever its class.

## 4. Prepare every wizard

- A `cast` to a subclass gives `null` for an object of another class.

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[ref-book-inheritance]: https://ddili.org/ders/d.en/inheritance.html
