# Introduction

## Loops

A *loop* runs a block of code over and over.

### `while`

A `while` loop tests its condition before each run of the block, and stops when the condition is false:

```d
int doublings(int value, int limit)
{
    int count = 0;

    while (value < limit)
    {
        value *= 2;
        count++;
    }

    return count;
}
```

```d
doublings(1, 100) // => 7
doublings(200, 100) // => 0
```

If the condition is false at the start, the block never runs.
Something in the block has to make the condition false in the end, or the loop never stops.

### `foreach` over a range of numbers

To run a block a known number of times, use `foreach` with a range:

```d
int sum = 0;

foreach (i; 0 .. 4)
{
    sum += i;
}

sum // => 6, as 0 + 1 + 2 + 3
```

`0 .. 4` includes 0 but not 4, so the block runs 4 times, with `i` taking each value in turn.
If the two numbers are equal, the block does not run at all.

### Changing a variable

There are short forms for changing a variable:

| Statement | Same as      |
| --------- | ------------ |
| `x += 2`  | `x = x + 2`  |
| `x -= 2`  | `x = x - 2`  |
| `x *= 2`  | `x = x * 2`  |
| `x++`     | `x = x + 1`  |
| `x--`     | `x = x - 1`  |

### Other loops

D also has a `for` loop, written as in C and Java, and a `do ... while` loop, which tests its condition after the block:

```d
for (int i = 0; i < 4; i++)
{
    // runs with i equal to 0, 1, 2 and 3
}
```

Inside any loop, `break` leaves the loop at once, and `continue` goes straight on to the next run:

```d
int sum = 0;

foreach (i; 0 .. 10)
{
    if (i == 2)
    {
        continue; // leave out 2
    }
    if (i > 4)
    {
        break; // stop for good
    }
    sum += i;
}

sum // => 8, as 0 + 1 + 3 + 4
```

A `return` inside a loop ends the whole function.
