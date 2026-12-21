# Introduction

## Contracts

A *contract* states what a function needs from its caller, and what it promises in return.
D checks contracts while the program runs, and a broken one stops it with an `AssertError`.
An `AssertError` is an `Error`, not an `Exception`: it reports a bug, as the [Exceptions concept][concept-exceptions] explains.

### `in` and `out`

An `in` contract is checked before the body of the function runs, and says what the function needs.
An `out` contract is checked when it returns, and says what it promises.
They are written between the header and the body:

```d
int half(int x)
in (x >= 0, "x must not be negative")
out (result; result <= x)
{
    return x / 2;
}
```

The text after the comma is an optional message.
In `out (result; ...)`, `result` is a name for the value that is returned.

A function can have several contracts, one after another.
Constructors and other member functions of a [struct][concept-structs] can have them too, and can use its fields:

```d
struct Jar
{
    int size;

    this(int size)
    in (size > 0)
    {
        this.size = size;
    }

    int room(int sweets)
    in (sweets >= 0)
    in (sweets <= size)
    {
        return size - sweets;
    }
}
```

### `invariant`

An `invariant` block states a condition that every value of a struct must satisfy whenever code outside can see it:

```d
struct Tank
{
    private int level;

    invariant
    {
        assert(level >= 0, "the level is below zero");
    }

    void drain(int amount)
    {
        level -= amount;
    }
}
```

It is checked at the end of the constructor, and at the start and end of each public member function.
So draining an empty tank stops the program.

### Contracts or exceptions

Use a contract for a mistake in the program, such as a caller that breaks the rules of a function.
Use an exception for a problem that a correct program can meet, such as bad input from a user.
Contracts can be left out of a finished program to make it faster, so they are never a way to check input.

[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
