# Introduction

## Exceptions

An *exception* is how D reports that something went wrong.
A function that cannot do what it was asked stops, and the exception travels back through its callers until some code handles it.
If no code does, the program ends with a message.

### Throwing

`throw` stops the function at once.
`new Exception("...")` creates the exception, with the text as its message:

```d
int withdraw(int balance, int amount)
{
    if (amount > balance)
    {
        throw new Exception("not enough money");
    }

    return balance - amount;
}
```

`enforce`, from `std.exception`, is a short form of "if not, throw".
It throws an `Exception` with the message when the condition is `false`:

```d
import std.exception : enforce;

enforce(amount <= balance, "not enough money");
```

### Catching

A `try` statement runs a block, and `catch` handles an exception that is thrown in it.
The message is in `e.msg`:

```d
try
{
    withdraw(5, 10);
}
catch (Exception e)
{
    // e.msg is "not enough money"
}
```

An `Error`, such as a failed `assert`, is a mistake in the program, and is not caught this way.

### Cleaning up

A `finally` block after `try` runs whether or not an exception was thrown.
A *scope guard* does the same job: `scope(exit)` runs a statement when the block that contains it ends, however it ends.

```d
void process(ref int count)
{
    scope(exit) count++;

    // count goes up even if something here throws
}
```

There are also `scope(success)`, which runs only when the block ends normally, and `scope(failure)`, only when it ends with an exception.

### Exceptions in tests

The tests use two functions from `std.exception`:

- `assertThrown!Exception(f(x))` checks that the call throws an `Exception`, and otherwise fails with the message `assertThrown failed: No Exception was thrown.`
- `collectExceptionMsg(f(x))` catches the exception, and gives its message.
