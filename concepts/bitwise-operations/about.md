# About

A number is stored as a pattern of *bits*, each 0 or 1.
The bitwise operators work on those bits, one position at a time.
They are used for flags, masks and compact data, and for some fast calculations.

## Writing bit patterns

A literal starting `0b` is in binary, and one starting `0x` is in hexadecimal, where each digit stands for four bits.
Underscores may separate the digits:

```d
0b1100      // => 12
0xFF        // => 255
0b1111_0000 // => 240
```

`writefln("%b", n)` shows `n` in binary, and `%x` in hexadecimal.
The [String Formatting concept][concept-string-formatting] covers `writefln`.

## The operators

| Operator | Meaning                                   | Example        | Result |
| -------- | ----------------------------------------- | -------------- | ------ |
| `&`      | bit is 1 in both                          | `0b1100 & 0b1010` | `0b1000` |
| `\|`     | bit is 1 in at least one                  | `0b1100 \| 0b1010` | `0b1110` |
| `^`      | bit is 1 in exactly one (exclusive or)    | `0b1100 ^ 0b1010` | `0b0110` |
| `~`      | every bit turned over                     | `~0b1100`      | `-13`  |
| `<<`     | the bits moved left, filling with zeros   | `0b1100 << 2`  | `0b110000` |
| `>>`     | the bits moved right, keeping the sign    | `0b1100 >> 1`  | `0b110` |
| `>>>`    | the bits moved right, filling with zeros  | `-16 >>> 28`   | `15`   |

A shift left by `n` multiplies by 2 to the power `n`, and a shift right divides by it, rounding down.
`~12` is `-13` because an `int` is stored so that all bits set is -1.

`>>` on a negative number copies its top bit into the empty places, so that the number stays negative: `-16 >> 2` is `-4`.
`>>>` fills with zeros instead.

Shifting by the size of the type or more, such as `1 << 32` for an `int`, has no defined result, and the compiler refuses a constant one.

`&`, `|` and `^` also work on `bool` values, as the [Booleans concept][concept-booleans] says.

## Operators that change a variable

Each has an assignment form, as `+=` does: `x &= mask`, `x |= mask`, `x ^= mask`, `x <<= 1`, `x >>= 1` and `x >>>= 1`.

## Working with single bits

Bit 0 is the rightmost.
`1 << n` is a number with only bit `n` set, which is a *mask* for that bit:

```d
int flags = 0;

flags |= 1 << 3;                // set bit 3
(flags & (1 << 3)) != 0         // => true, test bit 3
flags ^= 1 << 2;                // flip bit 2
flags &= ~(1 << 3);             // clear bit 3
```

- Set a bit with `|`, which never clears one.
- Clear a bit with `&` and the *inverse* of the mask.
- Flip a bit with `^`.
- Test a bit with `&`, and compare the result with 0.
  Do not compare it with 1, which is right only for bit 0.

The parentheses matter.
In C, a comparison is worked out before `&`, so `flags & 1 << 3 != 0` is not what it looks like, which is a common mistake.
D refuses to compile it until you add parentheses.

## Types

The operators work on integers.
For a byte, or any type smaller than `int`, the operands become `int`, so even `~b` for a `ubyte` gives an `int`, and has to be converted back with `cast`, as the [Integer Types concept][concept-integer-types] describes.
Use an unsigned type, such as `uint`, when you treat a number as a pattern of bits, so that the top bit is not a sign.

[concept-booleans]: https://exercism.org/tracks/d/concepts/booleans
[concept-integer-types]: https://exercism.org/tracks/d/concepts/integer-types
[concept-string-formatting]: https://exercism.org/tracks/d/concepts/string-formatting
