# About

[`std.random`][ref-phobos-std-random] makes random numbers, and chooses and shuffles values at random.

## Random numbers

[`uniform`][ref-phobos-uniform] gives a random number in a range.
The range **includes** its first value and **excludes** its last, as `0 .. 6` does in a `foreach`:

```d
import std.random : uniform;

int roll = uniform(1, 7);  // 1, 2, 3, 4, 5 or 6
```

A string as a template argument changes which ends are included: `"[]"` includes both, so `uniform!"[]"(1, 6)` is 1 to 6.
The `!` passes a template argument, as the [Templates concept][concept-templates] explains.

Given two `double` values, it gives a random `double` in the range, and `uniform01()` is a `double` from 0 up to, but not including, 1.

## Choosing and shuffling

```d
import std.random : choice, randomShuffle;

string colour = choice(["red", "green", "blue"]);

int[] cards = [1, 2, 3, 4, 5];
randomShuffle(cards);  // cards is in a random order
```

`choice` picks one element of an array, and `randomShuffle` puts the elements of an array in a random order, in place.

## Generators and seeds

Each of these functions takes its numbers from a *random number generator*.
Without being told which, they use a global one, which starts from a different *seed* each time that the program runs, so the results differ each time.

A generator can be made with a seed of your own, and given to the functions as the last argument:

```d
import std.random : Random, uniform;

Random rng = Random(42);
int a = uniform(0, 100, rng);
```

The same seed always gives the same sequence of numbers, which is called *pseudo-random*.
Declare a parameter `ref` when you pass a generator to a function of your own: a `Random` is a struct, so an ordinary parameter is a copy, and every call then gives the same numbers.

The repeated sequence makes a calculation that uses a seeded generator repeatable, which is what a test needs:

```d
Random first = Random(42);
Random second = Random(42);

uniform(0, 100, first) == uniform(0, 100, second) // => true
```

`Random(unpredictableSeed)`, with `unpredictableSeed` from the same module, is a generator that starts from a different place each time.
Do not rely on the actual numbers that a seed gives: they belong to the library, and may change between versions.

## Testing random code

A test cannot expect a particular random result, so it checks what is always true:

- a number from `uniform(1, 7)` is at least 1 and below 7;
- a shuffled array has the same length, and the same elements, as before;
- a result chosen by `choice` is one of the elements.

Or the test gives the code a generator with a seed, and checks that two runs agree.

## Take care

Pseudo-random numbers are not safe for passwords, keys or anything else that an attacker must not guess.
`std.random` is for games, simulations and examples.

[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[ref-phobos-std-random]: https://dlang.org/phobos/std_random.html
[ref-phobos-uniform]: https://dlang.org/phobos/std_random.html#uniform
