# About

An array can hold arrays, which makes a table of values, or a grid.
D has no special type for this: it is an [array][concept-arrays] whose elements are arrays.

## Arrays of arrays

`int[][]` is a dynamic array of dynamic arrays of `int`:

```d
int[][] grid = [[1, 2, 3], [4, 5, 6]];
```

The first index chooses the *row*, the inner array, and the second the element in it:

```d
grid[1][2]      // => 6
grid.length     // => 2, the number of rows
grid[0].length  // => 3, the length of a row
```

Each row is a separate array, and they need not have the same length.
Such a *jagged* array is allowed:

```d
int[][] jagged = [[1], [2, 3], []];
jagged[2].length // => 0
```

## Making an array of a given size

`new int[][](rows, columns)` allocates a rectangular array with every element 0:

```d
int[][] table = new int[][](2, 3); // [[0, 0, 0], [0, 0, 0]]
table[1][1] = 5;
```

## Static arrays

For a size known when the program is compiled, the type of a static array of arrays is written with the sizes in the *reverse* order from the index:

```d
int[3][2] fixed; // 2 rows of 3 columns
fixed[1][2] = 7;
fixed.length     // => 2
fixed[0].length  // => 3
```

`int[3][2]` reads as "an array of 2 elements, each an `int[3]`", which is why the 3 is the length of a row.
Static arrays are copied on assignment, whole, so `int[3][2]` is one block of six values.

## Looping

Loop over the rows, then over each row:

```d
int total = 0;

foreach (row; grid)
{
    foreach (value; row)
    {
        total += value;
    }
}

total // => 21
```

Name an index variable for the position:

```d
foreach (i, row; grid)
{
    foreach (j, value; row)
    {
        // value is grid[i][j]
    }
}
```

## Copying

`.dup`, from the [Slices concept][concept-slices], copies only the outer array: the new array has the same rows as the old one, which are not copied.
Changing an element through one changes it in the other:

```d
int[][] shallow = grid.dup;
shallow[0][0] = 99;
grid[0][0] // => 99, changed too
```

For a *deep* copy, copy each row:

```d
int[][] deep;

foreach (row; grid)
{
    deep ~= row.dup;
}
```

Now changing `deep` does not change `grid`.

## Many dimensions

The same idea gives three or more dimensions, as in `int[][][]`, but the more there are, the more it helps to wrap them in a struct with a name and some functions.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[concept-slices]: https://exercism.org/tracks/d/concepts/slices
