# About

An *exception* is how D reports that something went wrong: a function that cannot do what it was asked stops, and the exception travels back up through the callers until some code handles it.
If no code does, the program ends with a message.

## Throwing

`throw` stops the function at once, with an exception object:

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

`new Exception("...")` creates an object of the `Exception` class, with the text as its message.
The [Classes concept][concept-classes] covers `new` and classes.

[`enforce`][ref-phobos-enforce], from `std.exception`, is a short form of "if not, throw":

```d
import std.exception : enforce;

enforce(amount > 0, "amount must be positive");
```

It throws an `Exception` with that message when the condition is false.

## Catching

A [`try`][ref-spec-try] statement runs a block, and `catch` handles an exception thrown in it:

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

- The exception is given to the `catch` block as `e`, and `e.msg` is its message.
- A `catch` for a class also catches every class made from it, so `catch (Exception e)` catches all the ordinary exceptions.
- There may be several `catch` blocks, tried in order, and the first that fits runs.
  Put the most specific one first: a `catch` that can never run, because an earlier one catches everything that it would, is a compile error.
- Without a matching `catch`, the exception goes on to the caller.

A `finally` block runs whether or not an exception was thrown, which makes it the place for cleaning up:

```d
try
{
    // ...
}
catch (Exception e)
{
    // ...
}
finally
{
    // runs in every case
}
```

`throw e;` in a `catch` block throws the same exception again, for a caller to handle.

## `Exception` and `Error`

Both are kinds of `Throwable`:

- `Exception` is for problems that the program may expect and handle: bad input, a missing file, a failed conversion.
  The library has more specific classes, such as `ConvException`, which `to!int("abc")` throws, as the [Type Conversion concept][concept-type-conversion] says.
- `Error` is for mistakes in the program itself, such as an `assert` that fails (`AssertError`) or an index out of bounds (`ArrayIndexError`).
  They are not meant to be caught: the code should be fixed.

`catch (Exception e)` does not catch an `Error`, which is why a failed test shows its own message instead of being swallowed.

## Your own exceptions

A class made from `Exception` gives a more precise name, and can carry more information:

```d
class InsufficientFunds : Exception
{
    int missing;

    this(string msg, int missing)
    {
        super(msg);
        this.missing = missing;
    }
}
```

```d
throw new InsufficientFunds("not enough money", 5);
```

The [Inheritance concept][concept-inheritance] explains the colon and `super`.

## Scope guards

A *scope guard* runs a statement when the block that contains it ends, so cleaning up is written next to the code that needs it:

```d
void process()
{
    scope(exit) writeln("always");
    scope(success) writeln("no exception");
    scope(failure) writeln("an exception");

    // ...
}
```

- `scope(exit)` runs however the block ends;
- `scope(success)` runs only if it ends normally;
- `scope(failure)` runs only if it ends with an exception.

When several are in a block, they run in the reverse order of the writing.

## Exceptions in tests

`std.exception` has functions for tests:

```d
import std.exception : assertThrown, collectExceptionMsg;

assertThrown!Exception(withdraw(5, 10));
collectExceptionMsg(withdraw(5, 10)) // => "not enough money"
```

The `!` passes a template argument, as the [Templates concept][concept-templates] explains.
`assertThrown!T(expression)` fails unless `expression` throws a `T`, and `assertNotThrown` is the opposite.

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[concept-inheritance]: https://exercism.org/tracks/d/concepts/inheritance
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[concept-type-conversion]: https://exercism.org/tracks/d/concepts/type-conversion
[ref-phobos-enforce]: https://dlang.org/phobos/std_exception.html#enforce
[ref-spec-try]: https://dlang.org/spec/statement.html#TryStatement
