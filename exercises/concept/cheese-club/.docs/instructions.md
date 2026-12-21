# Instructions

We are starting a cheese club, which will choose new cheeses for our customers based on their tastes.

New members rate each of a list of cheeses from 1 to 5 stars.
Some customers turn out to be *emphatic*: they rate every cheese either 1 or 5, with nothing in between.
Their ratings would mislead the club, so they are handled separately.

A customer is represented by their ratings, an `int[]`, and a list of customers is an `int[][]`.

Tasks 1 to 3 each ask first for a general function that takes another function, then for a function of the cheese club that uses it.

## 1. Classify customers

Complete the `every` function, which takes a `const int[]`, `ratings`, and a `bool delegate(int)`, `test`.
It returns a `bool`, `true` if `test` gives `true` for every rating, and also if there are no ratings.

```d
every([2, 3, 4], x => x > 0) // => true
every([2, 0, 4], x => x > 0) // => false
```

Then complete the `isEmphatic` function, which takes a `const int[]`, `ratings`, and returns `true` if every rating is either 1 or 5.
Use `every`.

```d
isEmphatic([2, 3, 4, 4, 1]) // => false
isEmphatic([1, 5, 5, 1, 5]) // => true
```

## 2. Pick out the emphatic customers

Complete the `filter` function, which takes an `int[][]`, `customers`, and a `bool delegate(const int[])`, `keep`.
It returns an `int[][]` of the customers for which `keep` gives `true`, in their original order.

```d
filter([[1, 2], [3], [4, 5]], r => r.length == 2) // => [[1, 2], [4, 5]]
```

Then complete the `emphatics` function, which takes an `int[][]`, `customers`, and returns the customers who are emphatic.
Use `filter`.

```d
emphatics([[2, 3], [1, 5], [5, 5]]) // => [[1, 5], [5, 5]]
```

## 3. Change ratings to binary

Emphatic customers use only 1 and 5, so it is more convenient to change these to 0 and 1.

Complete the `map` function, which takes a `const int[]`, `ratings`, and an `int delegate(int)`, `change`.
It returns a new `int[]`, with `change` applied to each rating.

```d
map([1, 2, 3], x => 2 * x) // => [2, 4, 6]
```

Then complete the `toBinary` function, which takes the `const int[]` ratings of an emphatic customer.
It returns a new `int[]`, with each 1 changed to 0, and each 5 changed to 1.
Use `map`.

```d
toBinary([1, 1, 5, 5, 1]) // => [0, 0, 1, 1, 0]
```

## 4. Make a matrix of ratings

Complete the `toBinaryMatrix` function, which takes a list of emphatic customers, an `int[][]`, and returns an `int[][]` with each customer's ratings changed to binary.

```d
toBinaryMatrix([[1, 5], [5, 1]]) // => [[0, 1], [1, 0]]
```

## 5. Make a rating test

The club wants tests with different minimum ratings, to use with `every`.

Complete the `atLeast` function, which takes an `int`, `minimum`, and returns a `bool delegate(int)`.
The delegate that it returns gives `true` for a rating that is `minimum` or more.

```d
auto good = atLeast(4);
good(5) // => true
good(3) // => false
```
