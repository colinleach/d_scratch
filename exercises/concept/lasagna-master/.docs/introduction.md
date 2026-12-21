# Introduction

## Functions

### Functions with no result

A function whose return type is `void` gives no result.
It is called for what it does, such as changing something that it was given.
`return;`, with no value, leaves it early:

```d
import std.stdio : writeln;

void report(int minutes)
{
    if (minutes < 0)
    {
        return; // nothing is printed
    }

    writeln("Minutes: ", minutes);
}
```

### Storage classes of parameters

An ordinary parameter is a copy of its argument, so assigning to it does not affect the caller.
A word before the parameter's type, called a *storage class*, changes this:

| Storage class | The function...                                        |
| ------------- | ------------------------------------------------------ |
| `const`, `in` | may read the parameter, but not change it              |
| `ref`         | works on the caller's own variable, not a copy         |
| `out`         | gives a result back through the caller's own variable  |

```d
void increment(ref int x)
{
    x += 1;
}

int count = 5;
increment(count);
count // => 6
```

An `out` parameter is set to its type's initial value when the function starts: 0 for an `int`, but `nan` for a `double`.
Give it the value that you want before adding to it.
With `out` parameters, one function can give back several results:

```d
void divide(int total, int parts, out int each, out int left)
{
    each = total / parts;
    left = total % parts;
}

int each;
int left;
divide(10, 3, each, left);
each // => 3
left // => 1
```

### Arrays as parameters

When a function is given a dynamic array, it gets its own copy of the array's start and length, but the elements are the caller's:

```d
void change(int[] a)
{
    a[0] = 99; // the caller sees this
    a ~= 5;    // the caller does not see this
}

int[] list = [1, 2, 3];
change(list);
list // => [99, 2, 3]
```

To let a function change the length of the caller's array, the parameter has to be `ref`.
A `const` or `in` array parameter, as in `int total(in int[] values)`, promises that the elements will not change.

### Nested functions

A function can be declared inside another one, and can use its variables.
This suits a small step that only one function needs, though the exercise can be solved without it:

```d
int scaled(int n, int factor)
{
    int times(int x)
    {
        return x * factor;
    }

    return times(n) + times(1);
}
```

```d
scaled(3, 4) // => 16
```
