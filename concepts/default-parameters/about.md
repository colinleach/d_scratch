# About

A parameter can be given a *default value*, which the function uses when a call leaves out that argument:

```d
int price(int base, int taxPercent = 20, int fee = 0)
{
    return base + base * taxPercent / 100 + fee;
}
```

```d
price(100)         // => 120, as the tax is 20 and the fee 0
price(100, 10)     // => 110
price(100, 10, 5)  // => 115
```

The default is written after the parameter, with `=`.
Without named arguments, which are described below, a call may leave out arguments only from the end of the list: it cannot skip one in the middle and give the one after.

## Where defaults go

A default can be given to any parameter, but without named arguments, a call can leave out only arguments at the end.
By convention, the parameters with defaults are therefore the last ones, as above, after the parameters that every call must give.
A default before a parameter without one can be left out only by naming the arguments after it, as below.

```d
int f(int a, int b = 1, int c)
{
    return a + b + c;
}
// f(1, 2) does not compile: 1 is a and 2 is b, so c is missing
// f(1, c: 2) compiles, and gives 4
```

## Named arguments

A call can name its arguments, which lets it skip a default and give a later one, and also makes a call with many arguments easier to read:

```d
price(100, fee: 7) // => 127
```

Named arguments may come in any order, as long as every parameter without a default gets a value.
An unnamed argument after a named one goes to the next parameter, so `price(100, taxPercent: 10, 5)` gives 5 to `fee`.

## When the default is worked out

The default is an expression, and is evaluated each time a call needs it, in the place of the function's definition:

```d
int counter; // outside any function, so it keeps its value between calls

int next()
{
    counter += 1;
    return counter;
}

int withNext(int a, int b = next())
{
    return a + b;
}
```

```d
withNext(1)     // => 2, as next() is 1
withNext(1)     // => 3, as next() is 2
withNext(1, 10) // => 11, and next() is not called
```

This differs from Python, where a default is evaluated once, when the function is defined.
A default may use constants and other functions, but not the function's own earlier parameters.

## Leaving out a required argument

A call that leaves out an argument for a parameter with no default is a compile error.
The default must have the parameter's type, or a type that converts to it.

Defaults can make a call ambiguous when the function is also [overloaded][concept-overloading]: the [Overloading concept][concept-overloading] says how the compiler chooses.

[concept-overloading]: https://exercism.org/tracks/d/concepts/overloading
