# About

Most of what a D program does happens when it runs, but the compiler can also do work while it compiles, and the program then starts with the results.
D's tools for this are among its best known.

## Compile-time function evaluation

An ordinary function can run at compile time, if it is called where a value must be known then.
This is *compile-time function evaluation*, or CTFE.
An `enum` is such a place: its value must be known when the program is compiled:

```d
int factorial(int n)
{
    return n <= 1 ? 1 : n * factorial(n - 1);
}

enum fact5 = factorial(5); // worked out by the compiler
```

The function calls itself, as the [Recursion concept][concept-recursion] describes.
`fact5` is a constant 120 in the program, and `factorial(5)` is not called when it runs.
The same holds for tables:

```d
int[] squares(int n)
{
    int[] result;

    foreach (i; 0 .. n)
    {
        result ~= i * i;
    }

    return result;
}

static immutable table = squares(5); // [0, 1, 4, 9, 16]
```

A `static immutable` array is worked out by the compiler too, and is stored once.
An `enum` array would also work, but a new array is made each time that its name is used.

The same function can be called at run time, with any argument.
Only calls where the value must be known at compile time run in the compiler, so there is nothing special in the function.

Another place that needs a value at compile time is the size of a static array: `int[fact5] data;` is an array of 120 elements.

A function can run at compile time only if everything that it uses is known then.
A call that needs a variable of the running program is refused:

```d
int n = 3;
enum bad = factorial(n); // Error: variable `n` cannot be read at compile time
```

`__ctfe` is `true` inside a function that the compiler is running, for a function that must do something different there:

```d
string when()
{
    if (__ctfe)
    {
        return "while compiling";
    }

    return "while running";
}

enum early = when(); // "while compiling"
when()               // => "while running"
```

## `static if`

`if` decides while the program runs.
[`static if`][ref-spec-static-if] decides when it is compiled, and the branch not taken is not compiled at all:

```d
int bitsFor(T)()
{
    static if (is(T == int))
    {
        return 32;
    }
    else static if (is(T == long))
    {
        return 64;
    }
    else
    {
        static assert(false, "unsupported type");
    }
}
```

The first pair of parentheses is for the type, and the second, which is empty, for ordinary parameters:

```d
bitsFor!int()  // => 32
bitsFor!long() // => 64
```

`is(T == int)` is true when `T` is the type `int`: it is how a template asks about its types.
The [Templates concept][concept-templates] covers templates, and `static if` is what lets one choose different code for different types, as in the `opBinary` of the [Operator Overloading concept][concept-operator-overloading].

## `static assert`

[`static assert`][ref-spec-static-assert] is an `assert` that is checked while compiling, and fails the compile instead of the run:

```d
static assert(factorial(4) == 24);
static assert(int.sizeof == 4, "this code needs 32-bit ints");
```

It is a way to test a function that can run at compile time, and to refuse types that a template cannot work with.

## `static foreach`

[`static foreach`][ref-spec-static-foreach] repeats code at compile time, once for each value, which can write several declarations or statements.
Unlike `foreach`, it can stand outside a function, and loop over types:

```d
import std.meta : AliasSeq;

static foreach (T; AliasSeq!(int, double))
{
    T half(T value)
    {
        return value / 2;
    }
}
```

This declares two functions, one for `int` and one for `double`:

```d
half(5)   // => 2
half(5.0) // => 2.5
```

## `__traits`

[`__traits`][ref-spec-traits] asks the compiler about code: for example, `__traits(compiles, code)` is true if the code compiles, as in the [Immutability concept][concept-immutability], and `__traits(identifier, x)` is the name of `x`.
It is the basis of a good part of the library, but it is rarely needed in programs.

## When to use them

Compile-time work moves cost from the running program to the compile.
It gives faster programs, and errors caught earlier.
It is worth it for tables that never change, as `static immutable` arrays, and for checks on types.
For other work, an ordinary run-time function is easier to read and to debug.

[concept-immutability]: https://exercism.org/tracks/d/concepts/immutability
[concept-operator-overloading]: https://exercism.org/tracks/d/concepts/operator-overloading
[concept-recursion]: https://exercism.org/tracks/d/concepts/recursion
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[ref-spec-static-assert]: https://dlang.org/spec/version.html#static-assert
[ref-spec-static-foreach]: https://dlang.org/spec/version.html#staticforeach
[ref-spec-static-if]: https://dlang.org/spec/version.html#staticif
[ref-spec-traits]: https://dlang.org/spec/traits.html
