# Introduction

A *pointer* holds the address in memory of another value.
`int*` is the type "pointer to an `int`", `&x` is the address of the variable `x`, and `*p` is the value that `p` points to:

```d
int x = 5;
int* p = &x;

*p = 6;
x // => 6, as p points at x
```

A pointer that points to nothing is `null`, and reading through it crashes the program.

D programs seldom need pointers.
To change a caller's variable, use a `ref` parameter, from the [Functions concept][concept-functions].
To refer to part of an array, use a slice.

[concept-functions]: https://exercism.org/tracks/d/concepts/functions
