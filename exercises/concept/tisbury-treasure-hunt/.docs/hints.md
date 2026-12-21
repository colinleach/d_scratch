# Hints

## General

- The Phobos documentation describes [`Tuple`][ref-phobos-tuple].
- The fields of a tuple with names can be read by name.
- The [Strings concept][concept-strings] describes how to read one `char` of a string.

## 1. Extract a coordinate

- The answer is one field of the tuple.

## 2. Convert a coordinate

- Each character of the string can be read by its index.

## 3. Match coordinates

- Your function from task 2 turns one kind of coordinate into the other.
- Two tuples can be compared as a whole.

## 4. Combine matched records

- Your function from task 3 decides which record to make.
- There is a value of each type with every field empty.

## 5. Describe a record

- The fields of the record are in the order that the sentence needs them.
- [`format`][ref-phobos-format] can take all of them at once.

[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-phobos-format]: https://dlang.org/phobos/std_format.html#format
[ref-phobos-tuple]: https://dlang.org/phobos/std_typecons.html#Tuple
