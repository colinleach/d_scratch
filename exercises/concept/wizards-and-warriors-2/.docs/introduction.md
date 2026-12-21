# Introduction

## Overloading

*Overloading* is giving several functions the same name, so long as their parameters differ, in number or in type:

```d
string describe(int n)
{
    return "a number";
}

string describe(bool b)
{
    return "a yes or a no";
}

string describe(int a, int b)
{
    return "two numbers";
}
```

```d
describe(1)    // => "a number"
describe(true) // => "a yes or a no"
describe(1, 2) // => "two numbers"
```

The compiler looks at the arguments of each call, and picks the function whose parameters fit them.
Each overload is a separate function, with its own body.
A different return type alone is not enough, since a call does not say which result it wants.

Types that you declare, such as a [struct][concept-structs] or an [enum][concept-enums], count as different types, so each can have its own version of a function:

```d
enum Coin { penny, dime }
struct Note { int value; }

int worth(Coin coin)
{
    return coin == Coin.dime ? 10 : 1;
}

int worth(Note note)
{
    return 100 * note.value;
}
```

One overload can call another, which saves writing the same code twice.

### Member functions

The member functions of a struct, also called its *methods*, can be overloaded in the same way:

```d
struct Meter
{
    int total;

    void add()
    {
        total++;
    }

    void add(int amount)
    {
        total += amount;
    }
}
```

### Ambiguous calls

If no function fits exactly, the compiler looks for one that fits after converting the arguments, such as an `int` to a `long`.
When two functions fit equally well, the call is *ambiguous*, and does not compile:

```d
void show(int a, long b) {}
void show(long a, int b) {}

show(1, 2); // Error: matches multiple overloads
```

A function with [default parameters][concept-default-parameters] can often do the work of two overloads that only differ in an argument that is left out.
Overloads are needed when the types differ, or when the bodies do.

[concept-default-parameters]: https://exercism.org/tracks/d/concepts/default-parameters
[concept-enums]: https://exercism.org/tracks/d/concepts/enums
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
