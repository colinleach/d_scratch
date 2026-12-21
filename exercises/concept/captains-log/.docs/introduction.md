# Introduction

## Randomness

### Random numbers

`std.random` makes random numbers, and chooses and shuffles values at random.

`uniform` gives a random number in a range.
The range includes its first value and excludes its last:

```d
import std.random : uniform;

int roll = uniform(1, 7); // 1, 2, 3, 4, 5 or 6
```

Given two `double` values, it gives a random `double`.
A string after a `!` changes which ends are included: `uniform!"[]"(1, 6)` includes both.

### Choosing and shuffling

`choice` picks one element of an array.
`randomShuffle` puts the elements of an array in a random order, in place:

```d
import std.random : choice, randomShuffle;

string colour = choice(["red", "green", "blue"]);

int[] cards = [1, 2, 3, 4, 5];
randomShuffle(cards);
```

### Generators and seeds

The numbers come from a *random number generator*.
Unless you give one, a global generator is used, which differs each time that the program runs.
A generator made with a *seed* of your own, and given as the last argument, always produces the same sequence for the same seed:

```d
import std.random : Random, uniform;

Random first = Random(42);
Random second = Random(42);

uniform(0, 100, first) == uniform(0, 100, second) // => true
```
