# About

An array holds a numbered sequence of values, all of one type.
D has two kinds: dynamic arrays, which can grow, and static arrays, whose length is fixed.

## Dynamic arrays

`int[]` is the type of a [dynamic array][ref-spec-dynamic-arrays] of `int`.
A literal in square brackets gives its elements:

```d
int[] counts = [2, 0, 3, 1];
```

A dynamic array that is not given a value is empty:

```d
int[] none;
none.length // => 0
```

The type is also written `string[]` for an array of strings, and `double[]` for one of `double`.
A `string`, from the [Strings concept][concept-strings], is an array of characters, so most of the rules for arrays are the rules for strings too.
The exception is that the characters of a string cannot be assigned to.

### Indexing and length

Indexes start at 0.
`.length` is the number of elements, and `$` stands for it inside an index, so the last index is `$ - 1`:

```d
counts[0]     // => 2
counts[$ - 1] // => 1
counts.length // => 4
```

An element can be assigned to:

```d
counts[1] = 5;
counts // => [2, 5, 3, 1]
```

Indexing outside the array is a run-time error, which stops the program and fails the test: D checks every index.
That is a safer rule than in C, where such a mistake silently reads or writes memory that belongs to something else.

### Looping

`foreach` visits every element in turn, and a second variable before it gives the index:

```d
int total = 0;

foreach (c; counts)
{
    total += c;
}

foreach (i, c; counts)
{
    // i is the index, 0 to 3, and c the element
}
```

The index of a `foreach` is a `size_t`, an unsigned type that is as big as the machine's addresses.
It is not an `int`, so `int n = i;` does not compile: use `cast(int) i` where an `int` is needed.
The [Integer Types concept][concept-integer-types] covers the types.

`c` is a copy of the element, so changing it changes nothing.
Writing `ref` before it makes it the element itself:

```d
foreach (ref c; counts)
{
    c *= 2;
}
```

The [Loops concept][concept-loops] covers the other loops.

### Joining and growing

`~` joins two arrays, or an array and an element, into a new array, and `~=` appends to a variable:

```d
[1, 2] ~ [3]   // => [1, 2, 3]
[1, 2] ~ 3     // => [1, 2, 3]

int[] list = [1, 2];
list ~= 3;
list ~= [4, 5];
list // => [1, 2, 3, 4, 5]
```

An array grows by itself as needed: there is no need to say how big it will be.
To start with a number of elements, `new int[](5)` is an array of five elements, each of them 0.

### Comparing

`==` is true when two arrays have the same length, and equal elements in the same order:

```d
[1, 2] == [1, 2] // => true
[1, 2] == [2, 1] // => false
```

## Static arrays

`int[3]` is a [static array][ref-spec-static-arrays]: its length is part of its type, and can never change.
The length must be known when the program is compiled.

```d
int[3] point = [4, 5, 6];
int[3] origin;      // => [0, 0, 0]
int[5] sevens = 7;  // => [7, 7, 7, 7, 7]
```

Everything above about indexing, `.length`, `foreach` and `==` applies to static arrays too.
They cannot be appended to.

The important difference is that a static array is a *value*: assigning it to another variable makes a copy, and the two are independent.
A dynamic array is a window on memory, and assigning it makes a second window on the same elements, so changing one changes both, as the [Slices concept][concept-slices] explains:

```d
int[3] a = [1, 2, 3];
int[3] b = a;
b[0] = 99;
a // => [1, 2, 3]

int[] c = [1, 2, 3];
int[] d = c;
d[0] = 99;
c // => [99, 2, 3]
```

Use a dynamic array unless you know that the length is fixed, as for the days of a week, or the coordinates of a point.

## Arrays of arrays, and other values

The elements can be of any type, including arrays: the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays] covers `int[][]`.
To find an element, or to change an array as a whole, see the functions of [`std.algorithm`][ref-phobos-std-algorithm] and [`std.array`][ref-phobos-std-array], which the [Ranges concept][concept-ranges] introduces.

[concept-integer-types]: https://exercism.org/tracks/d/concepts/integer-types
[concept-loops]: https://exercism.org/tracks/d/concepts/loops
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/d/concepts/multi-dimensional-arrays
[concept-ranges]: https://exercism.org/tracks/d/concepts/ranges
[concept-slices]: https://exercism.org/tracks/d/concepts/slices
[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-phobos-std-algorithm]: https://dlang.org/phobos/std_algorithm.html
[ref-phobos-std-array]: https://dlang.org/phobos/std_array.html
[ref-spec-dynamic-arrays]: https://dlang.org/spec/arrays.html#dynamic-arrays
[ref-spec-static-arrays]: https://dlang.org/spec/arrays.html#static-arrays
