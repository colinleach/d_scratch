# Hints

## General

- The book *Programming in D* has chapters about [structs][ref-book-struct] and their [member functions][ref-book-member-functions].

## 1. Create a remote controlled car

- Declare each field inside the braces of the struct, and give a default value to a field that starts at something other than 0.
- A constructor is named `this`, and `this.speed` means the field, even when a parameter is also called `speed`.

## 2. Create a race track

- A struct with one field needs no constructor: a struct literal sets the field.

## 3. Drive the car

- A member function can use the fields by name.
- Check the battery before changing anything.

## 4. Check if a car can finish a track

- Work out how many more drives the battery allows, using integer division.
- From that, the distance that the car can still cover follows.

## 5. Drive a car around a track

- A `while` loop, as in the [Loops concept][concept-loops], can call `drive` again and again.
- The loop has two reasons to stop.

[concept-loops]: https://exercism.org/tracks/d/concepts/loops
[ref-book-member-functions]: https://ddili.org/ders/d.en/member_functions.html
[ref-book-struct]: https://ddili.org/ders/d.en/struct.html
