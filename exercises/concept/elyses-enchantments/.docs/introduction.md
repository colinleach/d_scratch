# Introduction

## Slices

### Slicing an array

`a[i .. j]` is the *slice* of the array `a` from index `i` up to, but not including, index `j`.
`$` stands for the length of the array:

```d
int[] a = [10, 20, 30, 40, 50];

a[1 .. 3] // => [20, 30]
a[3 .. $] // => [40, 50]
a[0 .. 0] // => [], which is empty
```

A slice is itself an array, of type `int[]` here.

### A slice shares memory

Slicing does not copy any elements.
A slice looks at the same ones as the array that it came from, so changing an element through one changes it in the other:

```d
int[] a = [10, 20, 30, 40, 50];
int[] middle = a[1 .. 4];

middle[0] = 99;
a // => [10, 99, 30, 40, 50]
```

Assigning a dynamic array to another variable does not copy it either.
The same happens when one is passed to a function: if the function changes an element, the caller sees the change.

### Copying

`.dup` gives a new array, with a copy of the elements, which can be changed without affecting the original:

```d
int[] b = [1, 2, 3];
int[] c = b.dup;

c[0] = 7;
b // => [1, 2, 3]
```

### Building new arrays from slices

`~` joins slices and elements into a new array, and leaves the originals as they were:

```d
int[] d = [1, 2, 3, 4, 5];

d[2 .. $] ~ d[0 .. 2] // => [3, 4, 5, 1, 2]
d[0 .. 2] ~ 9         // => [1, 2, 9]
9 ~ d[0 .. 2]         // => [9, 1, 2]
```

### Removing with the standard library

The function `remove`, from the module `std.algorithm.mutation`, removes the element at an index.
It does so by moving the later elements forward in the same memory, so it changes the array that it is given:

```d
import std.algorithm.mutation : remove;

int[] e = [10, 20, 30, 40];
int[] f = remove(e, 1);

f // => [10, 30, 40]
e // => [10, 30, 40, 40], as its elements have been moved
```
