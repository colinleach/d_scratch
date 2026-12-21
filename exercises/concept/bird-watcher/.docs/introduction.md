# Introduction

## Arrays

An *array* holds a numbered sequence of values, all of the same type.
D has dynamic arrays, which can grow, and static arrays, whose length is fixed.

### Dynamic arrays

`int[]` is the type of a dynamic array of `int` values.
The elements can be written in square brackets:

```d
int[] scores = [8, 5, 9];
```

Indexes start at 0, and `.length` is the number of elements.
Inside an index, `$` stands for the length:

```d
scores[0]     // => 8
scores[$ - 1] // => 9
scores.length // => 3
```

An element can be assigned a new value, as in `scores[1] = 6;`.
An index outside the array stops the program with an error.

`~=` appends an element to an array, and `~` joins arrays into a new one:

```d
int[] list = [1, 2];
list ~= 3;       // list is now [1, 2, 3]
list ~ [4, 5]    // => [1, 2, 3, 4, 5]
```

`==` is true when two arrays have equal elements in the same order.

### Looping over an array

`foreach` visits each element in turn:

```d
int highest = 0;

foreach (score; scores)
{
    if (score > highest)
    {
        highest = score;
    }
}
```

With two loop variables, the first is the index:

```d
foreach (i, score; scores)
{
    // i is 0, then 1, then 2
}
```

The loop variable `score` is a copy of the element.
Writing `ref` before it makes it the element itself, so that changing it changes the array:

```d
foreach (ref score; scores)
{
    score += 10;
}
```

The index `i` and the `.length` of an array are not of type `int`, but of an unsigned type called `size_t`.
Assigning one to an `int` variable is a compile error, so use `auto`.
Unsigned means that it is never negative: subtracting a larger number from a length gives a huge number instead, so compare by adding rather than subtracting.

### Static arrays

`int[3]` is a static array, which always has exactly 3 elements:

```d
int[3] point = [4, 5, 6];
```

Indexing, `.length`, `foreach` and `==` work as for dynamic arrays, but nothing can be appended.

A static array is copied when it is assigned to another variable, passed to a function or returned from one.
Changing the copy does not change the original:

```d
int[3] copy = point;
copy[0] = 99;
point[0] // => 4
```
