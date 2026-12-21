# Introduction

## Numbers

### Two types of number

D has several types for numbers.
The two you will use most are:

- `int`, for whole numbers, such as `42` and `-7`;
- `double`, for numbers with a fractional part, such as `2.5` and `-0.01`.

A number literal with a decimal point is a `double`.
Underscores can separate the digits of a long number, without changing its value:

```d
int population = 1_500_000;
double price = 2.5;
```

An `int` holds values up to about 2 billion.
The type `long` holds much larger whole numbers, and `float` is a smaller, less precise relative of `double`.

A `double` that has not been given a value starts as `nan`, "not a number", so give every variable a value.

### Arithmetic

`+`, `-`, `*` and `/` add, subtract, multiply and divide.

`/` on two `int` values is *integer division*: the fractional part of the result is discarded, which rounds towards zero.
`%` gives the remainder of that division, with the same sign as the number being divided:

```d
7 / 2  // => 3
-7 / 2 // => -3
7 % 2  // => 1
-7 % 2 // => -1
```

### Mixing `int` and `double`

When one side of an operator is an `int` and the other is a `double`, the `int` is converted to a `double`, and the result is a `double`:

```d
7 / 2.0 // => 3.5
3 * 1.5 // => 4.5
```

An `int` can be used wherever a `double` is expected.
The other way round is a compile error, because the fractional part would be lost.
A `cast` says that you accept the loss, and it discards the fractional part:

```d
double length = 9.75;
int wholeLength = cast(int) length; // => 9
```

A `cast` applies only to the value right after it, so put a whole calculation in parentheses:

```d
cast(int) (length / 2) // => 4
```

### Functions in `std.math`

The module `std.math`, part of the standard library, has mathematical functions.
An `import` line makes them available, and goes near the top of the file, below the `module` line:

```d
import std.math : abs, floor, round;
```

The names after the colon are the functions to import.

```d
floor(2.7) // => 2
round(2.5) // => 3
abs(-3)    // => 3
```

`floor` rounds down and `round` rounds to the nearest whole number, but both give a floating-point result, which needs a `cast` to become an `int`.

The operator `^^` raises a number to a power, so `2 ^^ 3` is 8.

### Comparisons

The operators `==`, `!=`, `<`, `<=`, `>` and `>=` compare two numbers, and give a `bool`:

```d
3 < 4            // => true
3 != 3           // => false
5 >= 1 && 5 <= 9 // => true
```

### Rounding errors

Many fractions, such as 0.1, cannot be stored exactly in a `double`, so a result can be very slightly different from the exact answer.
For this reason, tests compare `double` values with [`isClose`][ref-phobos-isclose], from `std.math`, rather than with `==`.
It is true when two values are nearly equal.
When the expected value is 0, the tests give it two more arguments, as in `isClose(x, 0.0, 0.0, 1e-9)`, where the last one is the largest difference allowed.

[ref-phobos-isclose]: https://dlang.org/phobos/std_math_operations.html#isClose
