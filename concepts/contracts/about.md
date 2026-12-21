# About

A *contract* states what a function needs from its caller, and what it promises in return.
D has contracts built into the language: they are checked while the program runs, and a broken one stops it with a message.

## `assert`

An `assert` states something that must be true at that point of the program:

```d
assert(balance >= 0);
assert(balance >= 0, "balance below zero"); // with a message
```

When the condition is false, an `AssertError` is thrown, with the message if there is one.
It is an `Error`, not an `Exception`, as the [Exceptions concept][concept-exceptions] explains: it reports a bug in the program, and is not meant to be caught and handled.
`dub test` does not build with `-release`, so asserts and contracts are enabled.

## `in` and `out`

An `in` contract is checked when the function is called, before the body.
It says what the function needs from its caller.
An `out` contract is checked when it returns, and says what it promises.
The short forms take a condition, and an optional message:

```d
int sqrtInt(int x)
in (x >= 0, "x must not be negative")
out (r; r * r <= x)
{
    int r = 0;

    while ((r + 1) * (r + 1) <= x)
    {
        r++;
    }

    return r;
}
```

In `out (r; ...)`, `r` is the result.
Calling `sqrtInt(-1)` stops with `AssertError: x must not be negative`, and a function whose result broke its `out` contract stops too.

A contract with more to say can use the long form, where blocks of statements follow `in` and `out`, and the body follows `do`:

```d
int doubled(int x)
in
{
    assert(x > 0);
}
out (result)
{
    assert(result > 0);
}
do
{
    return x * 2;
}
```

## `invariant`

An `invariant` block in a struct or a class is a condition that every object must satisfy whenever code outside it can see it:

```d
struct Account
{
    private int balance;

    invariant
    {
        assert(balance >= 0, "balance below zero");
    }

    this(int initial)
    {
        balance = initial;
    }

    void withdraw(int amount)
    {
        balance -= amount;
    }
}
```

The invariant is checked at the end of the constructor, and at the start and end of each public method.
An account that is left with a negative balance by `withdraw` stops with `AssertError: balance below zero`.
The [Structs concept][concept-structs] describes structs.

## Contracts or exceptions

They answer different questions:

- **A contract** is for a mistake in the program: a caller that broke the rules of the function, or a function that did not keep its promise.
  The fix is to change the code.
- **An exception** is for a problem that can happen in a correct program, such as bad input from a user, or a number that is too big.
  The code can recover from it, or report it.

So check the arguments from outside the program, such as text that a person typed, with `enforce` and exceptions, and use contracts for the rules between the parts of the program.
A caller should be written so that the contract holds, not so that it catches the `AssertError`.

## Turning them off

Contracts and asserts are for development.
A program compiled with `-release` leaves them out, to make it faster, and then nothing checks what they check, so a contract is never a way to validate input.
The one exception is `assert(false)`, which still stops the program, with no message.

[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
