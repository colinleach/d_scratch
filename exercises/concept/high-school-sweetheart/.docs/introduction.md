# Introduction

## UFCS

### Uniform function call syntax

In D, a call to any function declared at the top level of a module can be written with its first argument in front of a dot.
This is *uniform function call syntax*, or UFCS:

```d
int add(int a, int b)
{
    return a + b;
}
```

```d
int n = 4;

add(n, 3) // => 7
n.add(3)  // => 7, the same call
```

`add` is an ordinary function, declared in the ordinary way, and it can be called either way.
The other arguments, if there are any, stay between the parentheses.
When there are none, the parentheses may be left out altogether, so `f(x)`, `x.f()` and `x.f` all mean the same.

This works for functions from the standard library too, on values of any type.
It does not work for nested functions, those declared inside another function.

### Chaining calls

Nested calls have to be read from the inside outwards.
With UFCS, the same calls read from left to right, in the order that they happen, and each one gets the result of the one before:

```d
import std.array : replace;
import std.string : strip;
import std.uni : toUpper;

string text = "  hello, world ";

toUpper(replace(strip(text), "world", "there")) // => "HELLO, THERE"
text.strip.replace("world", "there").toUpper    // => "HELLO, THERE"
```

`replace`, from `std.array`, gives a new string in which every copy of its second argument has been changed into its third.

A long chain can be split over several lines, with each line starting with a dot.
