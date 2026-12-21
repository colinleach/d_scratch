# About

A value of one type often needs to become a value of another: a string of digits into a number, a number into text, a `double` into an `int`.
D has three tools for this: conversions that the compiler makes by itself, `cast`, and the `to` function of the standard library.

## Conversions the compiler makes

The compiler converts a smaller integer type to a larger one without being asked, such as an `int` to a `long`.
It also converts any integer to a `double`, though a very large one may lose its last digits.
It refuses many conversions that could lose information, such as `long` to `int` or `double` to `int`.
It does not refuse all of them: a negative `int` becomes a huge `uint`, and a `double` becomes a less precise `float`, without any error:

```d
int small = 5;
long big = small;    // fine
double d = small;    // fine

int back = big;      // Error: cannot implicitly convert expression `big` of type `long` to `int`
```

An integer literal that fits in the smaller type is also accepted: `ubyte b = 200;` compiles, but `int n = 200; ubyte b = n;` does not.
The [Numbers concept][concept-numbers] and the [Integer Types concept][concept-integer-types] show more of these rules.

## `cast`

`cast(T)` forces a value to type `T`, and the compiler trusts you that this is what you want.
It does not check:

```d
cast(int) 2.9    // => 2, the fractional part is dropped
cast(ubyte) 300  // => 44, the high bits are dropped
cast(char) 65    // => 'A'
```

Use `cast` when you know that the value fits, and want the cheapest conversion.
Use `to`, below, when the value may not fit.

## `to`

[`to`][ref-phobos-to], from `std.conv`, converts between a wide range of types, and checks the result.
The target type goes after the `!`, which the [Templates concept][concept-templates] explains:

```d
import std.conv : to;

to!int("42")      // => 42
to!double("3.5")  // => 3.5
to!string(42)     // => "42"
to!string(3.5)    // => "3.5"
to!long(5)        // => 5
to!int(3.7)       // => 3, rounded towards zero
```

When the value cannot be converted, `to` throws an exception, which stops the program unless the code handles it, as the [Exceptions concept][concept-exceptions] shows.
The exception is a `ConvException`, or its subclass `ConvOverflowException` for a number that does not fit:

```d
to!int("abc")  // throws ConvException: Unexpected 'a' when converting from type string to type int
to!int("42 ")  // throws ConvException: Unexpected ' ' when converting from type string to type int
to!int("")     // throws ConvException: Unexpected end of input when converting from type string to type int
to!ubyte(300)  // throws ConvOverflowException: Conversion positive overflow
```

A string must hold the whole number, with no spaces around it: remove them first, with `strip` from the [Strings concept][concept-strings].

### Enums

`to` also makes a member of an enum, from the [Enums concept][concept-enums], out of its number or its name, and checks that there is one:

```d
enum Weekday
{
    mon = 1,
    tue,
    wed,
}

to!Weekday(2)     // => Weekday.tue
to!Weekday("tue") // => Weekday.tue
to!Weekday(9)     // throws ConvException: Value (9) does not match any member value of enum 'Weekday'
```

### A character is not a digit

Converting a `char` with `to!int` gives the character's code, not the digit that it shows:

```d
to!int('7')  // => 55, the code of the character '7'
'7' - '0'    // => 7, the value of the digit
to!int("7")  // => 7, converting a string
```

To get the digits of a number, convert a one-character string, or subtract `'0'`.

## Checking input first

When bad input is expected, check before converting, and no exception is needed.
[`isNumeric`][ref-phobos-isnumeric], from `std.string`, tells whether a string looks like a number:

```d
import std.string : isNumeric;

isNumeric("12")   // => true
isNumeric("1.5")  // => true
isNumeric("abc")  // => false
isNumeric("")     // => false
```

It only looks at the form of the string, and does not promise that a conversion will work.
It accepts the suffixes that a number can have in D code, as in `"12L"` and `"5f"`, which `to!double` does not, and it is false for `"1e5"`, which `to!double` accepts.
It is also true for a string like `"1.5"`, which `to!int` cannot convert, so use `to!double` for such a string, or check the string with a loop over its characters, as the [Chars concept][concept-chars] describes.

## Arrays of digits

To turn an array of digits into a number, loop over it, as the [Arrays concept][concept-arrays] shows:

```d
int[] digits = [1, 2, 3];
int number = 0;

foreach (digit; digits)
{
    number = number * 10 + digit;
}

number // => 123
```

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[concept-chars]: https://exercism.org/tracks/d/concepts/chars
[concept-enums]: https://exercism.org/tracks/d/concepts/enums
[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
[concept-integer-types]: https://exercism.org/tracks/d/concepts/integer-types
[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[ref-phobos-isnumeric]: https://dlang.org/phobos/std_string.html#isNumeric
[ref-phobos-to]: https://dlang.org/phobos/std_conv.html#to
