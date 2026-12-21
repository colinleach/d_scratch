# Hints

## General

- The Phobos documentation describes [`std.random`][ref-phobos-std-random].

## 1. Generate a random planet class

- One function chooses an element of an array.
- Put the classes in an array of strings.

## 2. Generate a starship registry number

- Check which ends of the range are included.

## 3. Generate a stardate

- `uniform` works with `double` values too.

## 4. Generate a rounded stardate

- Choose a random whole number of tenths, then divide.
- Check that both ends of the range, 41000.0 and 42000.0, can come up.

## 5. Pick starships

- Shuffling a copy of the list, then taking a slice, never picks a name twice, as in the [Slices concept][concept-slices].

## 6. Roll dice that can be repeated

- Make one generator from the seed, and use it for every roll.

[concept-slices]: https://exercism.org/tracks/d/concepts/slices
[ref-phobos-std-random]: https://dlang.org/phobos/std_random.html
