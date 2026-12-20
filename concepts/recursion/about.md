# About

A function is *recursive* when it calls itself.
It solves a problem by solving a smaller one of the same kind, until the problem is so small that the answer is known.

```d
long factorial(int n)
{
    if (n <= 1)
    {
        return 1;
    }
    return n * factorial(n - 1);
}
```

```d
factorial(5) // => 120
```

A recursive function has two parts:

- the *base case*, where the answer is known without another call: `factorial(1)` is 1;
- the *recursive case*, which calls the function with a smaller problem, and uses the result: `factorial(n)` is `n * factorial(n - 1)`.

Each call must move closer to the base case, or it never ends.
The [Conditionals concept][concept-conditionals] covers the `if` that tests for the base case.

## How it runs

Each call has its own parameters and local variables, kept on the program's *stack*.
`factorial(3)` calls `factorial(2)`, which calls `factorial(1)`, which returns 1 to `factorial(2)`, which returns 2 to `factorial(3)`, which returns 6.

## Several recursive calls

A function may call itself more than once:

```d
int fib(int n)
{
    if (n < 2)
    {
        return n;
    }
    return fib(n - 1) + fib(n - 2);
}
```

```d
fib(10) // => 55
```

This is clear but slow for large `n`, because the same calls are repeated many times.
A loop, or storing results that are already known, is faster.

## When recursion goes wrong

If the base case is never reached, the calls pile up until the stack is full, and the program crashes:

```d
long forever(long n)
{
    return 1 + forever(n + 1); // no base case
}
```

On Linux, this ends with a *segmentation fault*, which a test shows as a crash with no helpful message.
A recursion that is correct, but very deep, does the same, at somewhere between a hundred thousand and a million calls on a typical computer, so an answer for a very large input is better written with a loop.
D does not promise to turn a recursive call at the end of a function into a loop, though the compiler may do so when it optimises.

Any recursion can be written as a loop, and the other way round.
Choose recursion where the problem is naturally made of smaller copies of itself, such as the elements of a nested structure, or a value defined in terms of the previous ones.

## Overflow

The result of a recursive calculation can overflow, as the factorial above does for `n` above 20, even in a `long`.
The [Integer Types concept][concept-integer-types] describes it.

[concept-conditionals]: https://exercism.org/tracks/d/concepts/conditionals
[concept-integer-types]: https://exercism.org/tracks/d/concepts/integer-types
