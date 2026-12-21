# Introduction

## Templates

A *template* is code with a type left open, which the compiler fills in each time that the code is used with a particular type.
One function or struct can then work with `int`, `string` and other types, without being written again for each.

### Function templates

A function template has an extra list, of *template parameters*, before the ordinary parameters:

```d
T larger(T)(T a, T b)
{
    return a > b ? a : b;
}
```

```d
larger(1, 2)     // => 2, with T as int
larger("a", "b") // => "b", with T as string
```

`T` stands for a type.
The compiler works it out from the arguments.
It can also be given, after a `!`:

```d
larger!double(1, 2.5) // => 2.5
```

`T` can be part of a longer type, such as `T[]`, an array of any type:

```d
T firstOf(T)(T[] items)
{
    return items[0];
}
```

```d
firstOf([7, 8, 9]) // => 7, with T as int
```

### Constraints

A condition after the parameters, `if (...)`, limits the types that a template accepts.
`std.traits` has tests of types, such as `isNumeric`:

```d
import std.traits : isNumeric;

T twice(T)(T value)
if (isNumeric!T)
{
    return value + value;
}
```

`twice(4)` and `twice(1.5)` compile, but `twice("a")` does not.

### Struct templates

A struct can have template parameters too.
They are always given with `!`, with parentheses when there is more than one:

```d
struct Box(T)
{
    string label;
    T content;
}
```

```d
Box!int box = Box!int("eggs", 12);
box.content // => 12
```

`Box!int` and `Box!string` are different types.
A function template can take one, and work out `T` from it:

```d
T contentOf(T)(Box!T box)
{
    return box.content;
}
```
