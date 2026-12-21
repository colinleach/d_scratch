# About

A *range* is a sequence of values that can be read one at a time, from the front.
Ranges are the idea behind most of D's loops and library functions, and an array is the most familiar one.

## What makes a range

A type is an *input range* when it has three members:

- `empty`, which says whether there are no values left;
- `front`, which is the first value left;
- `popFront()`, which moves on to the next value.

A `foreach` loop uses exactly these, so you can loop over any range, including one that you write yourself:

```d
struct Countdown
{
    int n;

    bool empty() const
    {
        return n <= 0;
    }

    int front() const
    {
        return n;
    }

    void popFront()
    {
        n--;
    }
}
```

`const` after a method's parameters promises that the method does not change the struct; the [Immutability concept][concept-immutability] covers it.

```d
foreach (x; Countdown(3))
{
    // x is 3, then 2, then 1
}
```

Arrays and strings are ranges too.
As a range, a string gives whole characters, each a `dchar`, but a plain `foreach` over a string gives its bytes, each a `char`: `"héllo"` has 5 values as a range, and 6 in the loop.
The [Chars concept][concept-chars] describes both types.
The [Structs concept][concept-structs] describes structs.
You rarely write a range type yourself: the standard library makes them for you.

## Making ranges

[`iota`][ref-phobos-iota], from `std.range`, is a range of consecutive numbers, with the same first and last rule as a [range in `foreach`][concept-loops]:

```d
import std.range : iota;

iota(5)         // 0, 1, 2, 3, 4
iota(1, 6)      // 1, 2, 3, 4, 5
iota(0, 10, 3)  // 0, 3, 6, 9
```

## Algorithms

`std.algorithm` has functions that take a range, and give a new range or a single value.
Those that need a function, such as a lambda from the [Higher-order Functions concept][concept-higher-order-functions], take it as a template argument after a `!`; the [Templates concept][concept-templates] covers the `!`.

| Function                      | Result                                              |
| ----------------------------- | --------------------------------------------------- |
| [`map!(f)`][ref-phobos-map]   | the values of the range, each changed by `f`        |
| [`filter!(p)`][ref-phobos-filter] | the values for which `p` is true                |
| [`sum`][ref-phobos-sum]       | the total of the values                             |
| [`count`][ref-phobos-count]   | how many values there are, or `count!(p)` how many satisfy `p` |
| `canFind(x)`                  | whether the range has the value `x`                 |
| `minElement`, `maxElement`    | the smallest and the largest value                  |
| [`sort`][ref-phobos-sort]     | the array, put in order, in place                   |

```d
import std.algorithm.iteration : map, filter, sum;

iota(1, 6).map!(x => x * x)             // 1, 4, 9, 16, 25
iota(1, 11).filter!(x => x % 2 == 0)    // 2, 4, 6, 8, 10
iota(1, 6).sum                          // => 15
```

The modules are `std.algorithm.iteration` for `map`, `filter` and `sum`, `std.algorithm.searching` for `count`, `canFind`, `minElement` and `maxElement`, and `std.algorithm.sorting` for `sort`.
`import std.algorithm;` imports all of them at once.

```d
import std.algorithm.searching : canFind, count;
import std.algorithm.sorting : sort;

int[] a = [5, 3, 8, 1];
a.count!(x => x > 2) // => 3
a.canFind(8)         // => true
a.sort();            // a is now [1, 3, 5, 8]
```

`sort` changes the array it is given; `a.sort!((x, y) => x > y)` sorts from the largest.

## Pipelines

Each function takes a range and gives a range, so calls can be chained with the dot, as the [UFCS concept][concept-ufcs] shows:

```d
[1, 2, 3, 4]
    .map!(x => x * 10)
    .filter!(x => x > 15)
    .sum // => 90
```

Read it from top to bottom: multiply each by 10, keep those above 15, add them up.

## Lazy evaluation

`map` and `filter` do no work when they are called: they give a range that calculates each value only when it is read.
This is *lazy evaluation*:

```d
int calls = 0;

auto doubled = [1, 2, 3].map!((x) { calls++; return x * 2; });
// calls is 0: nothing has been calculated yet

auto first = doubled.front;
// calls is 1: only the first value was needed
```

So a lazy range is cheap to make, and can describe a very long sequence without storing it.
It also means that its values are calculated again each time that it is read.

A lazy range is not an array.
It prints with `writeln` as its values, but cannot be stored in an `int[]`.
Some lazy ranges, such as the result of `filter`, have no `.length` or index, though others, such as `iota(1, 6)`, have both.
[`array`][ref-phobos-array], from `std.array`, makes an array from any range:

```d
import std.array : array;

int[] squares = iota(1, 6).map!(x => x * x).array; // [1, 4, 9, 16, 25]
```

Use `.array` when you need to index the result, to keep it, or to change it.

## Limits

`minElement` and `maxElement` on an empty range stop the program with an error.
`sum` of an empty range is 0.
A range of `int` values that is summed can overflow, as the [Integer Types concept][concept-integer-types] describes.

[concept-chars]: https://exercism.org/tracks/d/concepts/chars
[concept-higher-order-functions]: https://exercism.org/tracks/d/concepts/higher-order-functions
[concept-immutability]: https://exercism.org/tracks/d/concepts/immutability
[concept-integer-types]: https://exercism.org/tracks/d/concepts/integer-types
[concept-loops]: https://exercism.org/tracks/d/concepts/loops
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[concept-ufcs]: https://exercism.org/tracks/d/concepts/ufcs
[ref-phobos-array]: https://dlang.org/phobos/std_array.html#array
[ref-phobos-count]: https://dlang.org/phobos/std_algorithm_searching.html#count
[ref-phobos-filter]: https://dlang.org/phobos/std_algorithm_iteration.html#filter
[ref-phobos-iota]: https://dlang.org/phobos/std_range.html#iota
[ref-phobos-map]: https://dlang.org/phobos/std_algorithm_iteration.html#map
[ref-phobos-sort]: https://dlang.org/phobos/std_algorithm_sorting.html#sort
[ref-phobos-sum]: https://dlang.org/phobos/std_algorithm_iteration.html#sum
