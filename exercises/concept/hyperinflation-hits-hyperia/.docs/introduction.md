# Introduction

## Integer Types

D has integer types of fixed sizes, the same on every machine:

| Type     | Size    | Values                                |
| -------- | ------- | ------------------------------------- |
| `byte`   | 8 bits  | -128 to 127                           |
| `ubyte`  | 8 bits  | 0 to 255                              |
| `short`  | 16 bits | -32768 to 32767                       |
| `ushort` | 16 bits | 0 to 65535                            |
| `int`    | 32 bits | about -2.1 billion to 2.1 billion     |
| `uint`   | 32 bits | 0 to about 4.2 billion                |
| `long`   | 64 bits | about -9.2 to 9.2 quintillion         |
| `ulong`  | 64 bits | 0 to about 18.4 quintillion           |

The types starting with `u` are *unsigned*: they cannot be negative.
Each type has the properties `.min` and `.max`, its smallest and largest values:

```d
int.max   // => 2147483647
ubyte.max // => 255
```

### Overflow

Arithmetic on integers is not checked.
A result that does not fit wraps round to the other end of the range, with no error:

```d
int.max + 1 // => -2147483648
```

The module `core.checkedint` has functions that report an overflow, by setting a `bool` that you give them.
`adds`, `subs` and `muls` add, subtract and multiply signed numbers, either two `int` values or two `long` values:

```d
import core.checkedint : adds;

bool overflow = false;
int sum = adds(int.max, 1, overflow);
// overflow is now true, and sum holds the wrapped value
```

### Mixing sizes

The type of a calculation comes from its values, not from where the result goes.
Two `int` values are multiplied as `int`, even if the result is stored in a `long`.
`cast` changes the type of a value, so that the calculation is done in the larger type:

```d
int a = 100_000;
int b = 100_000;

long wrong = a * b;             // => 1410065408
long right = cast(long) a * b;  // => 10000000000
```

Values of the types smaller than `int` are turned into `int` before any arithmetic.
Putting the result back into the smaller type needs a `cast`, which drops the bits that do not fit:

```d
ubyte small = 200;
ubyte result = cast(ubyte)(small + 100); // => 44
```

### Signed and unsigned

When a signed and an unsigned value of the same size meet in an operation, the signed one is converted to unsigned first.
A negative number becomes a very large one:

```d
int negative = -1;
uint one = 1;

negative < one // => false
```

The same happens in an assignment, without any error: `uint u = negative;` gives `u` the value 4294967295.

Check for a negative value before comparing it with an unsigned one.
