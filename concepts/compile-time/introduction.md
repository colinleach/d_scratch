# Introduction

Most of what a program does happens when it runs, but the D compiler can also do work while it compiles, and the program then starts with the results.

A value that must be known when the program is compiled, such as that of an `enum`, is worked out by the compiler, even when it comes from a call to an ordinary function:

```d
int square(int n)
{
    return n * n;
}

enum area = square(12); // the compiler works out 144
```

`static if` and `static assert` are the versions of `if` and `assert` that are decided while compiling.
They let a template, from the [Templates concept][concept-templates], choose its code by type, or refuse a type:

```d
static assert(square(3) == 9); // checked when the program is compiled
```

[concept-templates]: https://exercism.org/tracks/d/concepts/templates
