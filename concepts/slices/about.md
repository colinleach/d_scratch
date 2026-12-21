# About

A *slice* is a view of a run of elements in an array.
In D, the type that the [Arrays concept][concept-arrays] calls a dynamic array, such as `int[]`, is a slice: a pointer to its first element, and a length.
So is a `string`, which is a slice of `immutable char`.

## Slicing

`a[i .. j]` is the slice from index `i` up to, but not including, index `j`.
`$` stands for the length, so `a[i .. $]` is "from `i` to the end":

```d
int[] a = [10, 20, 30, 40, 50];

a[1 .. 3] // => [20, 30]
a[3 .. $] // => [40, 50]
a[0 .. 0] // => [], which is empty
a[]       // => [10, 20, 30, 40, 50], the whole array
```

The first index must not be greater than the second, and neither may be past the end: the program stops with an error if they are.

## A slice shares memory

A slice does not copy the elements: it looks at the same ones as the array that it came from.
Changing an element through the slice changes it in the array too:

```d
int[] a = [10, 20, 30, 40, 50];
int[] middle = a[1 .. 4];

middle[0] = 99;
a // => [10, 99, 30, 40, 50]
```

This makes slicing fast, whatever the size, and is why functions take slices so freely.
It also means that you must think about who else can see the elements.
Assigning one slice to another variable, `int[] other = a;`, makes a second view of the same elements, not a copy.

Assigning to a slice, with `[]` on the left, changes its elements: to one value, or to the elements of another slice of the same length:

```d
int[] b = [0, 0];

a[1 .. 3] = 0;        // every element of the slice becomes 0
a[] = 5;              // every element of a becomes 5
b[] = a[0 .. 2];      // copies the elements: b is now [5, 5]
```

## Copying

`.dup` gives a new array with a copy of the elements, which the original does not share:

```d
int[] copy = a.dup;
copy[0] = -1;
a[0] // is unchanged
```

`.idup` also copies, but gives an array whose elements are `immutable`; for an array of `char`, that is a `string`.
Use it to turn a `char[]` that you have been changing into a `string`, and `.dup` to get a `char[]` that you may change out of a `string`.
The [Strings concept][concept-strings] covers `string`, and the [Chars concept][concept-chars] covers `char`:

```d
string s = "abc";
char[] chars = s.dup;
chars[0] = 'X';
chars.idup // => "Xbc"
s          // => "abc"
```

## Appending

When a slice grows with `~=`, D appends in place only if there is room in the memory behind the slice, and the slice already ends where its array's data ends.
Otherwise it makes a new array, with a copy of the elements, and the slice no longer shares memory with the original.

```d
int[] c = [1, 2, 3, 4, 5];
int[] part = c[1 .. 4];

part ~= 77;
c    // => [1, 2, 3, 4, 5], unchanged: the append was made in a new array
part // => [2, 3, 4, 77]
```

The result of `~=` may share memory with the original or not, so do not rely on either.
If you need independent data, `.dup` it first.

## Inserting and removing

Slices make a new array out of parts of an old one with `~`:

```d
int[] f = [10, 20, 30, 40];

f[0 .. 1] ~ [15] ~ f[1 .. $] // => [10, 15, 20, 30, 40], 15 inserted at index 1
f[0 .. 1] ~ f[2 .. $]        // => [10, 30, 40], the element at index 1 removed
```

The standard library function [`remove`][ref-phobos-remove], from `std.algorithm.mutation`, removes an element by moving the later ones forward in the same array, and gives the shorter slice:

```d
import std.algorithm.mutation : remove;

int[] g = [10, 20, 30, 40];
g = remove(g, 1);
g // => [10, 30, 40]
```

Because it works in place, it changes the elements of every other slice of the same array.
Use the slices-and-`~` form when the original must stay as it is.

## Slices and functions

When a slice is passed to a function, the function gets a copy of the pointer and length, not of the elements.
So it can change the elements, and the caller sees that, but cannot change the length that the caller sees.
The [Functions concept][concept-functions] has examples.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[concept-chars]: https://exercism.org/tracks/d/concepts/chars
[concept-functions]: https://exercism.org/tracks/d/concepts/functions
[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-phobos-remove]: https://dlang.org/phobos/std_algorithm_mutation.html#remove
