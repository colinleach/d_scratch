# Introduction

## Recursion

A function is *recursive* when it calls itself.
It solves a problem by solving a smaller one of the same kind, until the problem is so small that the answer is known:

```d
int sumTo(int n)
{
    if (n <= 0)
    {
        return 0;
    }

    return n + sumTo(n - 1);
}
```

```d
sumTo(4) // => 10, which is 4 + 3 + 2 + 1 + 0
```

A recursive function has two parts:

- the *base case*, where the answer is known without another call, here `n <= 0`;
- the *recursive case*, which calls the function with a smaller problem, and uses its result.

Each call must move closer to a base case, or the calls never end.
Each call has its own parameters and local variables, and they all take memory until the call returns.
If the calls pile up too far, the program crashes, and the tests show only a line such as `Program exited with code -11`.
If that happens, check the base case.

A recursive function can have more than one base case, and can move to a smaller problem by more than one step, such as from `n` to `n - 2`.

### Large results

The results of a recursive function can grow quickly, so a `long`, which holds much larger whole numbers than an `int`, is often used for them.
An `int` times a `long` gives a `long`, and a `long` is converted to a `double` in the same way as an `int`.
