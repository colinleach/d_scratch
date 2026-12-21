# Hints

## General

- The Phobos documentation describes [`std.datetime`][ref-phobos-datetime].

## 1. Read an appointment

- A `DateTime` can be made from text in the ISO format.

## 2. Check a date

- Making a `Date` from a bad text throws an exception.
- [Exceptions][concept-exceptions] can be caught.

## 3. Has the appointment passed?

- `DateTime` values can be compared.

## 4. Is it in the afternoon?

- Only the hour matters.

## 5. Book a follow-up

- There is a function that makes a `Duration` of a number of weeks.

## 6. Describe the appointment

- [`format`][ref-phobos-format] can pad a number with zeros.
- The month is a member of an enum, which can be converted to a number with `cast(int)`.

## 7. Find the anniversary

- A `Date` is made from a year, a month and a day.

[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
[ref-phobos-datetime]: https://dlang.org/phobos/std_datetime.html
[ref-phobos-format]: https://dlang.org/phobos/std_format.html#format
