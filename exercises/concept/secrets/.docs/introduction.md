# Introduction

## Bitwise Operations

### Bits

A number is stored as a pattern of *bits*, each 0 or 1.
A literal starting `0b` is written in binary, and one starting `0x` in hexadecimal, where each digit stands for four bits.
Underscores may separate the digits:

```d
0b1100      // => 12
0xFF        // => 255
0b1111_0000 // => 240
```

A `uint` is a whole number that cannot be negative, with 32 bits, and suits a number that is used as a pattern of bits.

### The operators

The bitwise operators work on each position of the bits separately:

| Operator | Meaning                            | Example           | Result     |
| -------- | ---------------------------------- | ----------------- | ---------- |
| `&`      | bit is 1 in both                   | `0b1100 & 0b1010` | `0b1000`   |
| `\|`     | bit is 1 in at least one           | `0b1100 \| 0b1010` | `0b1110`  |
| `^`      | bit is 1 in exactly one            | `0b1100 ^ 0b1010` | `0b0110`   |
| `~`      | every bit turned over              | `~0b1100`         | `-13`      |
| `<<`     | bits moved left, zeros come in     | `0b1100 << 2`     | `0b110000` |
| `>>`     | bits moved right, the sign is kept | `0b1100 >> 1`     | `0b0110`   |
| `>>>`    | bits moved right, zeros come in    | `-16 >>> 28`      | `15`       |

On a `uint`, which has no sign, `>>` and `>>>` give the same result.
Each of `&`, `|`, `^`, `<<`, `>>` and `>>>` has an assignment form, such as `x |= mask`.

### Single bits

Bit 0 is the rightmost one.
`1 << n` is a number with only bit `n` set, a *mask* for that bit:

```d
int flags = 0;

flags |= 1 << 3;            // set bit 3: flags is now 8
(flags & (1 << 3)) != 0     // => true, bit 3 is set
flags ^= 1 << 3;            // flip bit 3: flags is now 0
flags ^= 1 << 3;            // flip it again: flags is now 8
flags &= ~(1 << 3);         // clear bit 3: flags is now 0
```

Keep the parentheses when you compare the result of `&`.
The compiler refuses `flags & 1 << 3 != 0`, as the order of the operators is not what it seems.
