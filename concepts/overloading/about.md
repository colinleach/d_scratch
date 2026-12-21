# About

*Overloading* is giving several functions the same name, so long as their parameters differ:

```d
string describe(int n)
{
    return "an int";
}

string describe(string s)
{
    return "a string";
}

string describe(int a, int b)
{
    return "two ints";
}
```

```d
describe(1)      // => "an int"
describe("hi")   // => "a string"
describe(1, 2)   // => "two ints"
```

The compiler looks at the arguments of each call, and picks the function whose parameters fit.
The functions must differ in the number or the types of their parameters.
A different return type alone is not enough, and gives a compile error, because a call does not say which result it wants:

```d
int f(int a) { return 1; }
string f(int a) { return ""; }
// Error: function `f(int a)` conflicts with previous declaration
```

## Overloading member functions and constructors

Member functions of a struct can be overloaded in the same way, and so can its constructors:

```d
struct Account
{
    int balance;

    void deposit(int amount)
    {
        balance += amount;
    }

    void deposit(int coins, int notes)
    {
        balance += coins + 10 * notes;
    }
}
```

## How a call is resolved

When no function matches exactly, the compiler looks for the best match that needs only conversions of the kind it makes automatically, such as `int` to `long`:

1. an exact match of every argument;
2. a match that needs a conversion to a `const` or `immutable` type, if the function takes one;
3. a match that needs an automatic conversion, such as `int` to `long` or `double`.

```d
string kind(long n) { return "long"; }
string kind(double d) { return "double"; }

kind(1)    // => "long", as int becomes long more directly than double
kind(1.5)  // => "double"
```

If two functions fit equally well, the call is *ambiguous*, and does not compile:

```d
void f(int a, double b) { }
void f(double a, int b) { }

f(1, 1); // Error: `f` called with argument types `(int, int)` matches multiple overloads
```

Add a cast, or a function that fits exactly, to say which one is meant.

## Overloading and default parameters

A call can also match functions with [default parameters][concept-default-parameters], which makes more calls possible:

```d
void report(string name, int level = 0) { }
void report(string name) { }
```

Both fit `report("x")`.
The compiler prefers the one that needs no default.
It is clearer to avoid defining both.

## Overloading and enums

An enum member, from the [Enums concept][concept-enums], is a different type from `int`, so functions that take an enum and an `int` can have the same name without confusion.

## Names from several modules

Functions with the same name can be imported from different modules.
If functions from more than one module fit a call, the compiler reports a conflict, even if one of them fits better.
This is a more advanced matter, which this syllabus does not cover.

[concept-default-parameters]: https://exercism.org/tracks/d/concepts/default-parameters
[concept-enums]: https://exercism.org/tracks/d/concepts/enums
