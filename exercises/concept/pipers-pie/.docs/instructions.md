# Instructions

Piper is a keen pie baker, and wants to bake pies that are perfectly round.
That calls for the number π, and Piper has found a formula that approximates it by adding up terms:

```text
π / 2  is the sum, for k from 0 upwards, of  k! / (2k + 1)!!
```

The more terms are added, the closer the result is.

Solve each task with recursion.

## 1. Factorial

The factorial of `n`, written `n!`, is the product of the whole numbers from 1 to `n`, and `0!` is 1.

Complete the `factorial` function, which takes an `int`, `n`, from 0 to 20, and returns a `long`, its factorial.

```d
factorial(4) // => 24
```

## 2. Double factorial

The double factorial of `n`, written `n!!`, is the product of every second number from `n` downwards.
For an odd number it is `1 * 3 * 5 * ... * n`, and for an even number `2 * 4 * 6 * ... * n`.
`0!!` is 1.

Complete the `doubleFactorial` function, which takes an `int`, `n`, from 0 to 31, and returns a `long`.

```d
doubleFactorial(5) // => 15
doubleFactorial(6) // => 48
```

## 3. Approximate pi

Complete the `pipersPi` function, which takes an `int`, `lastTerm`, from 0 to 15, and returns a `double`, the approximation of π.
It is twice the sum of the terms `k! / (2k + 1)!!`, for `k` from 0 to `lastTerm`.

```d
pipersPi(0) // => 2
pipersPi(1) // => 2.66667
```

With `lastTerm` equal to 0, there is one term, `0! / 1!!`, which is 1, so the result is 2.
