# About

A *loop* runs a block of code over and over.
D has `while`, `do ... while`, `for` and `foreach` loops.

## `while`

A [`while` loop][ref-spec-while] tests its condition, a `bool`, before each run of the block, and stops when the condition is false:

```d
int count = 0;
int total = 0;

while (count < 4)
{
    total += count;
    count += 1;
}

total // => 6, as 0 + 1 + 2 + 3
```

If the condition is false at the start, the block never runs.
If nothing in the block ever makes it false, the loop never ends: a test that never finishes is the sign.

### `do ... while`

A [`do ... while` loop][ref-spec-do] tests its condition after the block, so the block always runs at least once.
Note the semicolon at the end:

```d
int n = 1;

do
{
    n *= 2;
}
while (n < 100);

n // => 128
```

## `for`

A [`for` loop][ref-spec-for] puts the set-up, the condition and the step on one line:

```d
int sum = 0;

for (int i = 1; i <= 4; i++)
{
    sum += i;
}

sum // => 10
```

1. The first part runs once, before the loop.
   A variable declared there exists only inside the loop.
2. The condition is tested before each run of the block.
3. The last part runs after each run of the block.

## `foreach` over a range of numbers

When a loop counts through consecutive numbers, a [`foreach` loop][ref-spec-foreach] with a range is the neatest:

```d
int sum = 0;

foreach (i; 1 .. 5)
{
    sum += i;
}

sum // => 10
```

`1 .. 5` includes its first number and excludes its last, so `i` takes the values 1, 2, 3 and 4.
The type of `i` is worked out from the range, and `i` is a copy: assigning to it does not change the loop.
The range is worked out once, before the loop starts.

`foreach_reverse` counts down: `foreach_reverse (i; 1 .. 5)` gives 4, 3, 2 and 1.

`foreach` also loops over the elements of arrays and other collections, which the [Arrays concept][concept-arrays] and the [Ranges concept][concept-ranges] cover.

Choose the simplest loop that fits: `foreach` when counting through a range, `while` when repeating until something happens, and `for` when the step is not simply one.

## Changing a variable

The loops above use short forms for changing a variable:

| Statement | Same as          |
| --------- | ---------------- |
| `i += 2`  | `i = i + 2`      |
| `i -= 2`  | `i = i - 2`      |
| `i *= 2`  | `i = i * 2`      |
| `i++`     | `i += 1`         |
| `i--`     | `i -= 1`         |

`++` and `--` can also be used inside a larger expression: `i++` has the value that `i` had before it was changed, and `++i` the value after.
Using them that way is usually harder to read than two statements.

## `break` and `continue`

[`break`][ref-spec-break] leaves the loop at once, and [`continue`][ref-spec-continue] skips the rest of the block and goes on with the next run:

```d
int sum = 0;

foreach (i; 0 .. 10)
{
    if (i % 2 == 0)
    {
        continue; // skip the even numbers
    }
    if (i > 6)
    {
        break; // stop for good
    }
    sum += i;
}

sum // => 9, as 1 + 3 + 5
```

They apply to the innermost loop that holds them.
A condition such as `while (true)`, which is always true, makes a loop that only `break` or `return` can end.

## Loops in functions

A `return` inside a loop ends the whole function, which is a way of stopping as soon as an answer is known.

[concept-arrays] and the [Ranges concept][concept-ranges] cover.

Choose the simplest loop that fits: `foreach` when counting through a range, `while` when repeating until something happens, and `for` when the step is not simply one.

## Changing a variable

The loops above use short forms for changing a variable:

| Statement | Same as          |
| --------- | ---------------- |
| `i += 2`  | `i = i + 2`      |
| `i -= 2`  | `i = i - 2`      |
| `i *= 2`  | `i = i * 2`      |
| `i++`     | `i += 1`         |
| `i--`     | `i -= 1`         |

`++` and `--` can also be used inside a larger expression: `i++` has the value that `i` had before it was changed, and `++i` the value after.
Using them that way is usually harder to read than two statements.

## `break` and `continue`

[`break`][ref-spec-break] leaves the loop at once, and [`continue`][ref-spec-continue] skips the rest of the block and goes on with the next run:

```d
int sum = 0;

foreach (i; 0 .. 10)
{
    if (i % 2 == 0)
    {
        continue; // skip the even numbers
    }
    if (i > 6)
    {
        break; // stop for good
    }
    sum += i;
}

sum // => 9, as 1 + 3 + 5
```

They apply to the innermost loop that holds them.
A condition such as `while (true)`, which is always true, makes a loop that only `break` or `return` can end.

## Loops in functions

A `return` inside a loop ends the whole function, which is a way of stopping as soon as an answer is known.
It is a compile error for a function that returns a value to be able to reach its end without a `return`, even after a loop.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[concept-ranges]: https://exercism.org/tracks/d/concepts/ranges
[ref-spec-break]: https://dlang.org/spec/statement.html#BreakStatement
[ref-spec-continue]: https://dlang.org/spec/statement.html#ContinueStatement
[ref-spec-do]: https://dlang.org/spec/statement.html#DoStatement
[ref-spec-for]: https://dlang.org/spec/statement.html#ForStatement
[ref-spec-foreach]: https://dlang.org/spec/statement.html#ForeachStatement
[ref-spec-while]: https://dlang.org/spec/statement.html#WhileStatement
