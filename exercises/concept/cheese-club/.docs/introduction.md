# Introduction

## Higher-order Functions

### Functions as values

In D, a function can be stored in a variable, passed to another function, and returned.
A *higher-order function* is one that takes a function, or returns one.

### Lambdas

A *lambda* is a function without a name, written where it is used.
The short form is `parameters => expression`:

```d
x => x + 1
(int a, int b) => a * b
```

The parameter types can be left out when the compiler can work them out from where the lambda is used.
A longer lambda has a block, with `return`:

```d
(int x)
{
    int doubled = 2 * x;
    return doubled + 1;
}
```

### Delegates

The type of a function value that you can call is written with `delegate`: `ReturnType delegate(Parameters)`.
A function can take one as a parameter, and call it like any function:

```d
int apply(int delegate(int) operation, int x)
{
    return operation(x);
}
```

```d
apply(x => x + 1, 4) // => 5
apply(x => x * x, 4) // => 16
```

### Closures

A lambda can use the variables of the function around it.
It keeps them alive for as long as it lives, even after that function has returned:

```d
int delegate(int) makeAdder(int n)
{
    return x => x + n;
}
```

```d
auto addFive = makeAdder(5);
addFive(1) // => 6
```

### Named functions

For a function declared at the top level of a module, `&name` gives a *function pointer*, of a different type, written `ReturnType function(Parameters)`.
A function pointer cannot be given where a `delegate` is expected.
For a nested function, `&name` gives a `delegate`, which can be passed on directly.
To pass on a top-level function where a `delegate` is expected, call it from a lambda:

```d
int twice(int x)
{
    return 2 * x;
}

apply(x => twice(x), 4) // => 8
```
