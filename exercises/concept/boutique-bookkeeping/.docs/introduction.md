# Introduction

## Ranges

A *range* is a sequence of values that are read one at a time, from the front.
An array is a range, and the standard library has many functions that work on ranges of any kind.

### Algorithms

These functions take a range, and give a new range or a single value.
Those that need a function, often a lambda, take it between parentheses after a `!`:

| Function          | Result                                                |
| ----------------- | ----------------------------------------------------- |
| `map!(f)`         | each value changed by `f`                             |
| `filter!(p)`      | the values for which `p` gives `true`                 |
| `sum`             | the total of the values                               |
| `count!(p)`       | how many values satisfy `p`                           |
| `canFind(x)`      | whether the value `x` is there                        |
| `minElement!(f)`  | the value for which `f` gives the smallest result     |
| `sort!(less)`     | the array, put in order, in place                     |

`import std.algorithm;` imports all of them.

```d
import std.algorithm;

int[] numbers = [5, 3, 8, 1];

numbers.count!(x => x > 2) // => 3
numbers.canFind(8)         // => true
numbers.sum                // => 17
numbers.minElement         // => 1
```

With a function, `minElement` compares the results of the function, but gives the element itself:

```d
import std.math : abs;

numbers.minElement!(x => abs(x - 7)) // => 8, the nearest to 7
```

### Sorting

`sort` changes the array that it is given, so sort a `.dup` of an array that must stay as it is.
The result of `sort` is not itself an array, so sort the copy in a statement of its own, and then use the copy.
Without a `!`, it sorts from the smallest.
Otherwise it takes a function of two values, which tells whether the first one belongs before the second:

```d
int[] copy = numbers.dup;

copy.sort();                 // copy is [1, 3, 5, 8]
copy.sort!((a, b) => a > b); // copy is [8, 5, 3, 1]
```

### Pipelines

Calls can be chained with the dot, so that each works on the result of the one before:

```d
[1, 2, 3, 4]
    .map!(x => x * 10)
    .filter!(x => x > 15)
    .sum // => 90
```

### Lazy ranges

`map` and `filter` do not calculate anything when they are called: they give a range that works out each value when it is read.
Such a range is not an array.
`array`, from `std.array`, reads it all, and makes an array:

```d
import std.array : array;
import std.range : iota;

int[] squares = iota(1, 6).map!(x => x * x).array; // [1, 4, 9, 16, 25]
```

`iota(1, 6)` is a range of the numbers from 1 up to, but not including, 6.

The elements of a `const` array are `const` too, so `.array` can give a `const(int)[]`, which is not an `int[]`.
When a function has a `const` array, and you need an array that can be changed, start from its `.dup`.
