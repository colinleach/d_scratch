# Introduction

## Multi-dimensional Arrays

### Arrays of arrays

An array can hold arrays, which makes a table or a grid.
`int[][]` is an array whose elements are arrays of `int`:

```d
int[][] grid = [[1, 2, 3], [4, 5, 6]];
```

The first index chooses the *row*, one of the inner arrays, and the second the element in that row:

```d
grid[1][2]     // => 6
grid.length    // => 2, the number of rows
grid[0].length // => 3, the length of a row
```

Each row is a separate array, so the rows may have different lengths.

### Making a grid of a given size

`new int[][](rows, columns)` makes a grid of that size, with every element 0:

```d
int[][] table = new int[][](2, 3); // [[0, 0, 0], [0, 0, 0]]
table[1][1] = 5;
```

### Looping

A `foreach` over a grid visits its rows, and a second one visits the elements of a row.
With a second variable, `foreach` also gives the index:

```d
foreach (i, row; grid)
{
    foreach (j, value; row)
    {
        // value is grid[i][j]
    }
}
```

### Copying

A row is a [slice][concept-slices], so assigning one does not copy its elements.
`.dup` on a grid copies only the outer array, and both grids still share their rows:

```d
int[][] shallow = grid.dup;
shallow[0][0] = 99;
grid[0][0] // => 99
```

To copy a grid completely, copy each row:

```d
int[][] deep;

foreach (row; grid)
{
    deep ~= row.dup;
}
```

[concept-slices]: https://exercism.org/tracks/d/concepts/slices
