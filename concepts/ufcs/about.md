# About

*Uniform function call syntax*, or UFCS, lets you call an ordinary function as if it were a member of its first argument:

```d
int twice(int x)
{
    return 2 * x;
}

int add(int a, int b)
{
    return a + b;
}
```

```d
int n = 4;

twice(n)  // => 8
n.twice() // => 8, the same call
add(n, 3) // => 7
n.add(3)  // => 7, the same call
```

`x.f(y)` is rewritten by the compiler as `f(x, y)`, when `x` has no member named `f`.
The function is not special in any way: it is an ordinary function, declared anywhere that the code can see, and it can still be called the first way.

## Leaving out parentheses

When a function has no other arguments, the parentheses may be left out:

```d
n.twice // => 8
```

Use this for functions that read like a property of the value, such as `n.twice`, and keep the parentheses for those that do something, as in `s.strip()`.

## Chaining

UFCS makes a sequence of calls read from left to right, in the order that they happen, instead of inside-out:

```d
import std.string : strip;
import std.uni : toUpper;

string shout(string s)
{
    return s ~ "!";
}

string name = "  ada ";

shout(toUpper(strip(name))) // => "ADA!"
name.strip.toUpper.shout    // => "ADA!"
```

Each call gets the result of the one before as its first argument.
This is the style of most D code that uses the standard library, which the [Ranges concept][concept-ranges] relies on.

## Which functions can be called this way

- It works with any type, including built-in ones such as `int`, `string` and arrays, so you can add "methods" to them just by writing a function that takes one as its first parameter.
- The function must be declared at the top level of a module, not inside another function.
- A function from another module needs to be imported, as always.
- The first argument is the one before the dot, and the others come in the parentheses.

A function that is a *member* of a type, the way the [Structs concept][concept-structs] describes, takes precedence over a free function with the same name.
If `x` has its own member `f`, `x.f(y)` calls it, and never the free function.

## No extra access

UFCS is only a different way to write the call, and gives no extra access to a type.
A free function in another module cannot use the members that a type marks `private`.
In the same module it can, as any code there can, which the [Classes concept][concept-classes] explains.

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[concept-ranges]: https://exercism.org/tracks/d/concepts/ranges
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
