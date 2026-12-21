# Hints

## General

- The Phobos documentation describes [`Nullable`][ref-phobos-nullable].
- The [Structs concept][concept-structs] describes how to read and change the fields of an employee.

## 1. Label the ID

- Test whether there is a value before getting it.

## 2. Label the department

- A fallback can stand in for a missing value.
- `std.uni` has a function that changes a string to capitals.

## 3. Make a badge

- The functions of tasks 1 and 2 give two of the parts.

## 4. Find an employee's ID

- Look at each employee in turn.
- Decide what to return when the loop finds nothing.

## 5. Add up the salaries of those with no ID

- Only some employees add to the total.

## 6. Revoke an ID

- One method empties a `Nullable`.

[concept-structs]: https://exercism.org/tracks/d/concepts/structs
[ref-phobos-nullable]: https://dlang.org/phobos/std_typecons.html#Nullable
