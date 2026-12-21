# Introduction

## Operator Overloading

A [struct][concept-structs] can say what operators such as `+` and `<` mean for its values, with member functions that have special names.
This is *operator overloading*.
The examples below are all members of this struct:

```d
struct Length
{
    int meters;

    // the operator functions go here
}
```

### Equality

`==` already works on structs, and compares every field.
To give it another meaning, write `opEquals`; `!=` then follows it too:

```d
bool opEquals(const Length rhs) const
{
    return meters == rhs.meters;
}
```

`rhs` is the value on the right of the operator, and the `const` after the parameters promises not to change the one on the left.

### Ordering

`<`, `<=`, `>` and `>=` all use one function, `opCmp`.
It returns a negative number if the left value is smaller, a positive number if it is larger, and 0 if neither:

```d
int opCmp(const Length rhs) const
{
    if (meters < rhs.meters)
    {
        return -1;
    }

    return meters > rhs.meters ? 1 : 0;
}
```

### Arithmetic

`a + b` means `a.opBinary!"+"(b)`, so one function, `opBinary`, serves several operators.
It receives the operator as a string, `op`, written in an extra pair of parentheses before the parameters.
This is a *template parameter*: it is known when the program is compiled.
In the call, the `!` passes `"+"` as that parameter.

```d
Length opBinary(string op)(Length rhs) const
{
    static if (op == "+")
    {
        return Length(meters + rhs.meters);
    }
    else static if (op == "-")
    {
        return Length(meters - rhs.meters);
    }
    else
    {
        static assert(false, "operator " ~ op ~ " is not supported");
    }
}
```

`static if` is an `if` that is decided when the program is compiled, and `static assert(false, ...)` stops the compiler with a message.

A condition after the parameters, `if (...)`, limits a function to some operators.
For two of them, join the tests with `||`, as in `if (op == "+" || op == "-")`.
This adds `length * 3`, whose right value is not a `Length`:

```d
Length opBinary(string op)(int factor) const
if (op == "*")
{
    return Length(meters * factor);
}
```

### Unary and assignment operators

`-a` calls `opUnary`, and `a += b` calls `opOpAssign`, which changes the left value:

```d
Length opUnary(string op)() const
if (op == "-")
{
    return Length(-meters);
}

void opOpAssign(string op)(Length rhs)
if (op == "+")
{
    meters += rhs.meters;
}
```

Having `+` does not give a struct `+=`: each has to be written.

[concept-structs]: https://exercism.org/tracks/d/concepts/structs
