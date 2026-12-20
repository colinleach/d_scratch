# About

D has integer types of fixed sizes, the same on every machine:

| Type     | Size    | Smallest value             | Largest value              |
| -------- | ------- | -------------------------- | -------------------------- |
| `byte`   | 8 bits  | -128                       | 127                        |
| `ubyte`  | 8 bits  | 0                          | 255                        |
| `short`  | 16 bits | -32768                     | 32767                      |
| `ushort` | 16 bits | 0                          | 65535                      |
| `int`    | 32 bits | -2147483648                | 2147483647                 |
| `uint`   | 32 bits | 0                          | 4294967295                 |
| `long`   | 64 bits | -9223372036854775808       | 9223372036854775807        |
| `ulong`  | 64 bits | 0                          | 18446744073709551615       |

The types starting with `u` are *unsigned*: they cannot be negative, and reach twice as high.
Use `int` unless you have a reason not to, and `long` when numbers may pass two billion.

Each type has properties for its limits:

```d
int.max    // => 2147483647
long.min   // => -9223372036854775808
ubyte.max  // => 255
```

## Literals

An integer literal is an `int` if it fits, otherwise a `long`.
A suffix chooses another type: `5L` is a `long`, `5u` is a `uint`, and `5UL` is a `ulong`.
Underscores can separate the digits of a long number, as in `1_000_000`.

## Wrap-around

Arithmetic on integers is not checked, and a result that does not fit wraps round, without any error:

```d
ubyte b = 255;
b++;
b // => 0

uint u = 0;
u--;
u // => 4294967295

int.max + 1 // => -2147483648
```

For this reason, results that may be huge, such as a factorial or a sum of many large values, should use `long` or `ulong`.

### Detecting overflow

[`core.checkedint`][ref-phobos-checkedint] has functions that do the arithmetic and report whether it overflowed, through a `bool` that they set to true:

```d
import core.checkedint : adds, muls;

bool overflow = false;
int sum = adds(int.max, 1, overflow);
// overflow is now true, and sum has the wrapped value
```

`adds`, `subs` and `muls` are for signed numbers, and `addu`, `subu` and `mulu` for unsigned ones.
The flag stays true once set, so it is checked after the whole calculation.
Another way is to do the sum in a larger type, such as `long` for `int`, and check the result against the limits of the smaller one.

## Promotion

Arithmetic is never done in a type smaller than `int`: the operands of `+` or `*` are first converted to `int`, so the result of adding two `byte` or two `ubyte` values is an `int`:

```d
ubyte a = 200;
ubyte b = 100;
auto c = a + b; // c is an int, 300
// ubyte d = a + b; // Error: cannot implicitly convert expression of type `int` to `ubyte`
ubyte d = cast(ubyte) (a + b); // 44, the value wrapped
```

## Signed and unsigned together

When an operation mixes a signed and an unsigned type of the same size, the signed value is converted to unsigned, which gives surprising results for negative numbers:

```d
int negative = -1;
uint one = 1;

negative < one // => false, as -1 became 4294967295
```

Avoid unsigned types except where you need their range, or for bits: the [Bitwise Operations concept][concept-bitwise-operations] uses them.
Convert explicitly, with `cast`, when you have to mix them.

## `size_t`

`size_t` is the unsigned type that holds sizes and indexes.
On a 64-bit system it is a `ulong`.
The `.length` of an array is a `size_t`, as is the index in `foreach (i, x; array)`, so `int n = array.length;` does not compile: use `cast(int)`, or `size_t` itself.
The [Arrays concept][concept-arrays] covers the arrays.

## Choosing a type

- `int` for most numbers;
- `long` for large ones, such as an amount of money in cents, or a count that may pass two billion;
- `ubyte` for one byte of data, and `uint` or `ulong` for bit patterns;
- `size_t` for sizes, and for indexes that come from a `.length`.

The [Type Conversion concept][concept-type-conversion] covers converting between them.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[concept-bitwise-operations]: https://exercism.org/tracks/d/concepts/bitwise-operations
[concept-type-conversion]: https://exercism.org/tracks/d/concepts/type-conversion
[ref-phobos-checkedint]: https://dlang.org/phobos/core_checkedint.html
