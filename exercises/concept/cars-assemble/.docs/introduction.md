# Introduction

## Conditionals

### `if`, `else if` and `else`

An `if` statement runs a block of code only when a condition is true.
The condition goes in parentheses, and is a `bool`, such as the result of a comparison.
The block goes between braces:

```d
int shippingCost(int items)
{
    if (items == 0)
    {
        return 0;
    }
    else if (items <= 3)
    {
        return 5;
    }
    else
    {
        return 8;
    }
}
```

```d
shippingCost(0) // => 0
shippingCost(2) // => 5
shippingCost(7) // => 8
```

The conditions are tested in order, and only the block of the first true condition runs.
So the second condition does not need to say `items > 0`: it is reached only when `items` is not 0.
The `else` block runs when no condition was true.
Both `else if` and `else` are optional.

A `return` ends the function at once, so no statement after it runs.

A function that returns a value must return one whichever way it goes.
If the compiler finds a way to reach the end of the function without a `return`, that is a compile error.
A final `else`, or a `return` after the `if` statement, avoids this.

### Combining conditions

The logical operators `&&`, `||` and `!` combine conditions:

```d
if (items >= 4 && items <= 10)
{
    // runs when items is from 4 to 10
}
```

D does not allow `4 <= items <= 10`: write two comparisons.

### The conditional operator

`condition ? a : b` has the value `a` when the condition is true, and `b` when it is false.
It is a short way to choose between two values:

```d
int boxes = items > 10 ? 2 : 1;
```
