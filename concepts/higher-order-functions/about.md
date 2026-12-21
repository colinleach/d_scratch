# About

A *higher-order function* takes a function as an argument, or returns one.
In D, functions are values that can be stored in variables, passed to other functions, and returned.

## Function pointers

A *function pointer* refers to a named function.
`&name` gives the pointer, and its type is written `ReturnType function(Parameters)`:

```d
int twice(int x)
{
    return 2 * x;
}

int function(int) f = &twice;
f(4) // => 8
```

`&` takes the address of the function, as the [Pointers concept][concept-pointers] explains for variables.
A function can take one as a parameter, and call it as if it were the function itself:

```d
int apply(int function(int) op, int x)
{
    return op(x);
}

apply(&twice, 4) // => 8
```

`alias` gives a long type a short name, which helps with function types:

```d
alias IntOp = int function(int);

int apply(IntOp op, int x)
{
    return op(x);
}
```

## Lambdas

A *lambda*, or function literal, is a function without a name, written where it is used.
The short form is `parameters => expression`:

```d
apply(x => x + 1, 4)         // => 5
apply((int x) => x * x, 4)   // => 16
```

The parameter types can be left out when the compiler can work them out from where the lambda is used, as in the first call.
The longer form has a block:

```d
auto product = (int x, int y)
{
    return x * y;
};

product(3, 4) // => 12
```

Note the semicolon after the closing brace: it ends the declaration of `product`.

## Delegates and closures

A lambda can use variables of the function around it, as a nested function can, but a function declared at the top level cannot.
It then keeps those variables alive for as long as it lives, as a *closure*:

```d
int delegate(int) makeAdder(int n)
{
    return (int x) => x + n;
}
```

```d
auto addFive = makeAdder(5);
addFive(1) // => 6
```

`n` belongs to the call of `makeAdder`, which has finished, but `addFive` still sees it.
The garbage collector keeps it for as long as it is needed.

The type of such a function is a [`delegate`][ref-spec-delegates], written `ReturnType delegate(Parameters)`: a function pointer with the variables that it uses attached.

- A lambda that does not use the variables of its surroundings can be either a function pointer or a delegate, as the type that it is assigned to says.
- A lambda that does use them is only a delegate, and cannot be given to a parameter that expects a function pointer.
- A function pointer, such as `&twice`, cannot be given to a parameter that expects a delegate: write a lambda that calls it, `x => twice(x)`, instead.

A parameter that should accept both kinds is written with a template, as the standard library functions that take functions are, and the [Templates concept][concept-templates] covers that.

A closure captures the variables themselves, not their values at the time:

```d
int base = 10;
auto addBase = (int x) => x + base;

base = 20;
addBase(1) // => 21
```

A function that returns a closure can keep state between calls:

```d
auto makeCounter()
{
    int count = 0;
    return () { count++; return count; };
}
```

```d
auto counter = makeCounter();
counter(); // => 1
counter(); // => 2
```

## Using them with arrays

Functions that apply a function to all the elements of an array, such as `map` and `filter`, are in `std.algorithm`, and are the topic of the [Ranges concept][concept-ranges].
Writing one by hand is a good exercise:

```d
int sumOf(int function(int) op, int[] values)
{
    int total = 0;

    foreach (v; values)
    {
        total += op(v);
    }

    return total;
}
```

```d
sumOf(x => x * x, [1, 2, 3]) // => 14
```

[concept-pointers]: https://exercism.org/tracks/d/concepts/pointers
[concept-ranges]: https://exercism.org/tracks/d/concepts/ranges
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[ref-spec-delegates]: https://dlang.org/spec/type.html#delegates
