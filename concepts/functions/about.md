# About

The [Basics concept][concept-basics] introduced functions with parameters and a result.
This concept adds functions with no result, several ways of passing parameters, and functions inside functions.

## Functions with no result

A function whose return type is `void` gives no result.
It is called for what it does, such as changing something that it was given, and `return;`, with no value, leaves it early:

```d
void report(int n)
{
    if (n < 0)
    {
        return; // nothing to report
    }
    // ...
}
```

A `void` function cannot be used as a value, as in `int x = report(3);`.

## Parameters

An ordinary parameter is a copy of its argument, which the function may change without the caller noticing.
A *storage class* before the type changes how the parameter works.

| Storage class | The function...                                                               |
| ------------- | ----------------------------------------------------------------------------- |
| `const`       | may read the parameter, but not change it                                     |
| `in`          | may read the parameter, but not change it; also a promise not to keep it      |
| `ref`         | works on the caller's own variable, not a copy                                |
| `out`         | works on the caller's own variable, which starts as its type's initial value  |

### `const` and `in`

The compiler stops a function from assigning to a `const` or `in` parameter, which makes clear that the function only reads it:

```d
int total(in int[] values)
{
    int sum = 0;
    foreach (v; values)
    {
        sum += v;
    }
    return sum;
}
```

`in int[]` is a good way to say "a collection that this function reads".
It is `const`, with a promise not to keep the value after the function returns, which the compiler checks only with an extra option.
The [Immutability concept][concept-immutability] explains `const`.

### `ref`

`ref` lets a function change a variable of its caller.
The argument must be a variable, not a value:

```d
void increment(ref int x)
{
    x += 1;
}

int count = 5;
increment(count);
count // => 6
```

`increment(5)` does not compile, since there is nothing to change.

### `out`

An `out` parameter is for giving results back.
It is set to its type's initial value when the function starts, and the function is expected to give it a value.
Together, `out` parameters let one function return several results:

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

The [Tuples concept][concept-tuples] covers another way to return several values.

## Arrays and slices as parameters

An array is passed as a slice: the function gets its own copy of the pointer and length, but looks at the caller's elements.
So it can change the elements, and the caller sees them change, but changing its own copy of the length, or appending to it, does not affect the caller:

```d
void change(int[] a)
{
    a[0] = 99;   // the caller sees this
    a ~= 5;      // the caller does not see this
}

int[] list = [1, 2, 3];
change(list);
list // => [99, 2, 3]
```

A `const` or `in` parameter promises not to change the elements.
Use it for arrays that a function only reads.
A static array, by contrast, is a value: the function gets a full copy of it.

## Nested functions

A function can be declared inside another, and can use the variables of the function around it:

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

A nested function can be called only from inside the function that holds it, so it is a way to keep a helper out of the module's list of names.
It is declared before the code that calls it.

## Returning early

A `return` ends the function at once, wherever it is.
It is often clearer to return early for the simple cases, and leave the rest of the function for the main case:

```d
int safeDivide(int a, int b)
{
    if (b == 0)
    {
        return 0;
    }
    return a / b;
}
```

## Function attributes

Words after the parameters, called *attributes*, make promises about a function, which the compiler checks:

| Attribute | The function...                                                             |
| --------- | --------------------------------------------------------------------------- |
| `pure`    | does not read or change global variables that can change                    |
| `nothrow` | does not throw exceptions, from the [Exceptions concept][concept-exceptions] |
| `@safe`   | does nothing that could corrupt memory                                      |

```d
int square(int n) pure nothrow @safe
{
    return n * n;
}
```

A `@safe` function can call only functions that are safe too, and the same holds for `pure`.
A `nothrow` function may call one that throws only if it catches the exception.
None of them is needed to solve the exercises, but you will see them in the documentation of the library.

[concept-basics]: https://exercism.org/tracks/d/concepts/basics
[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
[concept-immutability]: https://exercism.org/tracks/d/concepts/immutability
[concept-tuples]: https://exercism.org/tracks/d/concepts/tuples
