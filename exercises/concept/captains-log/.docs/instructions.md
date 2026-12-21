# Instructions

Mary plays a role playing game in which she is the captain of a starship, and keeps the captain's log.
She enjoys making up the story, but not the random details.
Write the functions that make them up for her.

## 1. Generate a random planet class

Planets are sorted into classes, each named by one letter.
The classes are D, H, J, K, L, M, N, R, T and Y.

Complete the `randomPlanetClass` function, which returns one of them at random, as a `string`.

```d
randomPlanetClass() // => "K", for example
```

## 2. Generate a starship registry number

A registry number is `"NCC-"` followed by a number from 1000 to 9999, both included.

Complete the `randomShipRegistryNumber` function, which returns one at random, as a `string`.

```d
randomShipRegistryNumber() // => "NCC-1947", for example
```

## 3. Generate a stardate

Complete the `randomStardate` function, which returns a random `double` from 41000.0, included, up to 42000.0, excluded.

```d
randomStardate() // => 41458.15721, for example
```

## 4. Generate a rounded stardate

The crew complains about the long decimals.

Complete the `roundedStardate` function, which returns a random `double` from 41000.0 to 42000.0, both included, with at most one digit after the decimal point.

```d
roundedStardate() // => 41732.6, for example
```

## 5. Pick starships

Complete the `pickStarships` function, which takes a `const string[]`, `starships`, with no name twice, and an `int`, `count`, no larger than the number of names.
It returns, as a `string[]`, that many different names from the list, chosen at random.
The list does not change.

```d
pickStarships(["NCC-5011", "NCC-1228", "NCC-7039"], 2) // => ["NCC-7039", "NCC-5011"], for example
```

## 6. Roll dice that can be repeated

To settle arguments, Mary wants to be able to replay a game's dice.

Complete the `rollDice` function, which takes an `int`, `count`, and a `uint`, `seed`, a whole number that cannot be negative.
It returns an `int[]` of `count` random rolls, each from 1 to 6.
The same seed always gives the same rolls.

```d
rollDice(3, 42) == rollDice(3, 42) // => true
```
