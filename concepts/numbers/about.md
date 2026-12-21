# About

D has several types for numbers, which differ in size and in whether they hold whole numbers or numbers with a fractional part.
This concept covers the two most common: `int` for whole numbers, and `double` for the others.

## Integers

[`int`][ref-spec-basic-types] has 32 bits, and holds whole numbers from -2147483648 to 2147483647.
[`long`][ref-spec-basic-types] has 64 bits, and holds numbers up to 9223372036854775807.
The [Integer Types concept][concept-integer-types] covers the others.

Integer arithmetic is never checked: a result that is too big for the type silently wraps round.

```d
int.max + 1 // => -2147483648
```

### Literals

A decimal integer literal is an `int` if it fits, and a `long` if it does not.
Underscores can separate the digits of a long number, to make it easier to read, and they do not change its value:

```d
1_000_000     // => 1000000
3_000_000_000 // => 3000000000, a long
0xff          // => 255, in hexadecimal
0b101         // => 5, in binary
```

### Division and remainder

`/` on two integers is *integer division*: the result is an integer, with the fractional part discarded, which rounds towards zero.
`%` gives the remainder, which has the sign of the left operand.
C, Java and C# do the same.
In JavaScript, `%` works this way, but `/` keeps the fractional part.
In Python, `//` rounds down, and `%` takes the sign of the right operand.

```d
7 / 2   // => 3
-7 / 2  // => -3
7 % 3   // => 1
-7 % 2  // => -1
7 % -2  // => 1
```

Dividing an integer by zero stops the program with a crash, unlike dividing a `double`.
Check that a divisor is not zero when it could be.

### Powers

`^^` raises a number to a power, and is evaluated from right to left:

```d
2 ^^ 10     // => 1024
2 ^^ 3 ^^ 2 // => 512, as 2 ^^ (3 ^^ 2)
```

## Floating-point numbers

[`double`][ref-spec-basic-types] holds numbers with a fractional part, with 64 bits and about 15 decimal digits of precision.
A literal with a decimal point or an exponent is a `double`:

```d
2.5    // => 2.5
1e3    // => 1000
1.5e-7 // => 1.5e-07
```

`float`, with 32 bits and about 7 digits, is smaller and less precise.
A literal ending in `f`, such as `2.5f`, is a `float`.
Use `double` unless you have a reason not to.

`writeln` prints a `double` with six significant digits, so `writeln(1.0 / 3)` prints `0.333333`, though the value has many more digits.

Dividing a `double` by zero is not an error:

```d
1.0 / 0  // => inf
-1.0 / 0 // => -inf
```

### Not a number

A `double` that has not been given a value starts as `nan`, "not a number", unlike an `int`, which starts at 0:

```d
double price;
price // => nan
```

`nan` is a deliberately obvious wrong answer, which spreads through any calculation that uses it: `price * 2` is also `nan`.
Every comparison with `nan` is false, even `nan == nan`, except `!=`, which is always true.
[`isNaN`][ref-phobos-isnan], from `std.math`, is the way to check for it.

### Rounding errors

Many fractions, such as 0.1, have no exact representation as a `double`, so results can differ from the exact answer in the last digits.
The sum of 0.1 and 0.2 is not exactly 0.3, so `==` on floating-point values is often false when it should be true.
Use [`isClose`][ref-phobos-isclose] from `std.math` to compare them:

```d
import std.math : isClose;

double x = 0.1;
double y = 0.2;

x + y == 0.3        // => false
isClose(x + y, 0.3) // => true
```

With literals, `0.1 + 0.2 == 0.3` is `true`, because the compiler works it out itself, with more digits than a `double` has.

By default `isClose` allows a relative difference of one part in a billion (`1e-9`).
When the expected value is 0, a relative difference means nothing, so give an absolute tolerance too: `isClose(result, 0.0, 0.0, 1e-9)`.

## Mixing integers and floating-point numbers

When an operation has an `int` and a `double`, the `int` is converted to a `double`, and the result is a `double`:

```d
7 / 2.0 // => 3.5
3 * 1.5 // => 4.5
```

So `7 / 2` is `3`, but `7 / 2.0` is `3.5`.

D converts an integer to a larger integer type, such as a `long`, or to a `double`, without being asked, though a very large integer may lose its last digits as a `double`.
It refuses to convert a `double` to an integer type, or a `long` to an `int`, because information could be lost.
It does allow a `double` to become a `float`, which has fewer digits:

```d
double d = 2.9;
int i = d;       // Error: cannot implicitly convert expression `d` of type `double` to `int`
int j = cast(int) d; // => 2
```

A [`cast`][ref-spec-cast] says that you accept the loss.
Casting a `double` to an integer type discards the fractional part, so it rounds towards zero: `cast(int) -2.9` is `-2`.
The [Type Conversion concept][concept-type-conversion] covers safer ways to convert.

## Functions in `std.math`

The [`std.math`][ref-phobos-std-math] module has the usual mathematical functions.
Each module must be imported, and `import std.math : floor, round;` imports only the functions that follow the colon.

| Function     | Result                                                      | Example            |
| ------------ | ----------------------------------------------------------- | ------------------ |
| `floor(x)`   | the largest whole number not above `x`, as a floating-point | `floor(2.7)` is 2  |
| `ceil(x)`    | the smallest whole number not below `x`, as a floating-point | `ceil(2.1)` is 3   |
| `round(x)`   | the nearest whole number, with halves rounded away from 0   | `round(2.5)` is 3  |
| `lround(x)`  | the same as `round`, but as a `long`                        | `lround(-2.5)` is -3 |
| `abs(x)`     | the absolute value, of an integer or a floating-point number | `abs(-3)` is 3     |
| `sqrt(x)`    | the square root                                             | `sqrt(4.0)` is 2   |

`floor`, `ceil` and `round` give a floating-point number, so convert the result with `cast(int)` or use `lround` where you need an integer.

## Comparison operators

These operators compare two numbers, and give a `bool`:

| Operator | Meaning                  | Example  | Result  |
| -------- | ------------------------ | -------- | ------- |
| `==`     | equal to                 | `2 == 3` | `false` |
| `!=`     | not equal to             | `2 != 3` | `true`  |
| `<`      | less than                | `2 < 3`  | `true`  |
| `<=`     | less than or equal to    | `2 <= 3` | `true`  |
| `>`      | greater than             | `2 > 3`  | `false` |
| `>=`     | greater than or equal to | `2 >= 3` | `false` |

Combine them with the operators of the [Booleans concept][concept-booleans]:

```d
int age = 30;

age >= 18 && age < 65 // => true
```

[concept-booleans]: https://exercism.org/tracks/d/concepts/booleans
[concept-integer-types]: https://exercism.org/tracks/d/concepts/integer-types
[concept-type-conversion]: https://exercism.org/tracks/d/concepts/type-conversion
[ref-phobos-isclose]: https://dlang.org/phobos/std_math_operations.html#isClose
[ref-phobos-isnan]: https://dlang.org/phobos/std_math_traits.html#isNaN
[ref-phobos-std-math]: https://dlang.org/phobos/std_math.html
[ref-spec-basic-types]: https://dlang.org/spec/type.html#basic-data-types
[ref-spec-cast]: https://dlang.org/spec/expression.html#CastExpression
