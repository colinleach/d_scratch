# Introduction

## Type Conversion

### Converting between types

The compiler converts some values by itself, such as an `int` to a `long` or to a `double`.
Conversions such as `long` to `int`, or `double` to `int`, have to be asked for, with `cast` or with `to`.

### `cast`

`cast(T)` forces a value to the type `T`, without checking that it fits:

```d
cast(int) 2.9   // => 2, the fractional part is dropped
cast(ubyte) 300 // => 44, which is 300 - 256, as a ubyte only goes up to 255
```

### `to`

`to`, from `std.conv`, converts between many types, including numbers and strings.
The type that you want goes after the `!`:

```d
import std.conv : to;

to!int("42")     // => 42
to!double("3.5") // => 3.5
to!string(42)    // => "42"
```

`to` checks the conversion.
When it cannot be done, as in `to!int("abc")` or `to!int("42 ")`, it throws an exception, which stops the program.

### Characters and digits

A `char` converts to the number of its code, not to the digit that it shows:

```d
to!int('7')   // => 55
'7' - '0'     // => 7
to!int("7")   // => 7
```

### Checking a string first

`isNumeric`, from `std.string`, tells you whether a string looks like a number, so that you can check it before converting it:

```d
import std.string : isNumeric;

isNumeric("12")  // => true
isNumeric("1.5") // => true
isNumeric("abc") // => false
isNumeric("")    // => false
```

A string such as `"1.5"` can be converted to a `double`, but not to an `int`.
