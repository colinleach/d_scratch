# About

A struct can define what the operators `+`, `-`, `==`, `<` and others mean for its own type, by giving it member functions with special names.
This is *operator overloading*, and it lets a type that stands for a quantity, such as a sum of money, be used with the notation of arithmetic:

```d
struct Money
{
    long cents;
}
```

```d
Money total = Money(500) + Money(250);
```

The [Structs concept][concept-structs] describes structs, and the [Overloading concept][concept-overloading] describes giving functions the same name.

## Binary operators

`a + b` is rewritten by the compiler as `a.opBinary!"+"(b)`, so a struct defines every binary operator, such as `+`, `-` and `*`, with one function, which receives the operator as a string:

```d
struct Money
{
    long cents;

    Money opBinary(string op)(Money rhs) const
    {
        static if (op == "+")
        {
            return Money(cents + rhs.cents);
        }
        else static if (op == "-")
        {
            return Money(cents - rhs.cents);
        }
        else
        {
            static assert(false, "operator " ~ op ~ " is not supported");
        }
    }
}
```

```d
Money(500) + Money(250) // => Money(750)
Money(500) - Money(250) // => Money(250)
```

- `(string op)` is a template parameter: the compiler makes a version of the function for each operator that the code uses.
  The [Templates concept][concept-templates] covers templates, and the [Compile-time concept][concept-compile-time] covers `static if`.
- `static if` chooses between the branches when the program is compiled, so only the branch for the operator in use is part of that version.
- `static assert(false, ...)` makes using any other operator, such as `*`, a compile error, with the message.
- `rhs` is the right-hand operand, and `const` after the parameters promises that the function does not change the left one.

An operator can have different versions for different right-hand types, restricted with `if (op == "*")` after the parameters:

```d
Money opBinary(string op)(long factor) const
if (op == "*")
{
    return Money(cents * factor);
}
```

```d
Money(500) * 3 // => Money(1500)
```

For `3 * Money(500)`, where the struct is on the right, the function is called `opBinaryRight`.

## Unary operators

`-a` and `~a` call `opUnary`, in the same way, with the operator as the string:

```d
Money opUnary(string op)() const
if (op == "-")
{
    return Money(-cents);
}
```

```d
-Money(500) // => Money(-500)
```

## Equality and ordering

`==` compares structs field by field, which is correct for most structs, so `opEquals` is needed only for another meaning of "equal":

```d
bool opEquals(const Money rhs) const
{
    return cents == rhs.cents;
}
```

`<`, `<=`, `>` and `>=` need one function, `opCmp`, which returns a negative number when the left value is smaller, 0 when they are equal, and a positive number when it is larger:

```d
int opCmp(const Money rhs) const
{
    if (cents < rhs.cents)
    {
        return -1;
    }
    if (cents > rhs.cents)
    {
        return 1;
    }
    return 0;
}
```

```d
Money(500) > Money(250) // => true
```

Subtracting the two values, as `cents - rhs.cents`, is shorter but can overflow, so compare them instead.

`!=` is the opposite of `==`, and needs no function of its own.

## Assignment operators

`a += b` is `opOpAssign`, which changes the left value:

```d
void opOpAssign(string op)(Money rhs)
if (op == "+")
{
    cents += rhs.cents;
}
```

```d
Money total = Money(0);
total += Money(500); // total is Money(500)
```

If a struct has `opBinary` for `+` but no `opOpAssign`, `a += b` does not compile.

## Take care

Give an operator the meaning that readers expect.
`+` that subtracts, or `==` that changes something, makes code hard to understand.
Only a type that really is a number, a vector or something like them should overload the arithmetic operators.

[concept-compile-time]: https://exercism.org/tracks/d/concepts/compile-time
[concept-overloading]: https://exercism.org/tracks/d/concepts/overloading
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
