# About

## `format`

[`format`][ref-phobos-format], from `std.format`, builds a string from a *format string* and some values.
In the format string, each `%` followed by a letter is a *specifier*, which is replaced by the next value, shown as the letter says:

```d
import std.format : format;

format("%s has %d items costing %.2f", "Ann", 3, 4.5)
// => "Ann has 3 items costing 4.50"
```

| Specifier | Shows the value as                                              |
| --------- | --------------------------------------------------------------- |
| `%s`      | text, in the way that `writeln` would show it, whatever the type |
| `%d`      | a whole number, in decimal                                      |
| `%f`      | a number with a decimal point                                   |
| `%e`      | a number in scientific notation                                 |
| `%x`      | a whole number in hexadecimal, `%X` with capital letters        |
| `%b`      | a whole number in binary                                        |
| `%c`      | a character                                                     |
| `%%`      | a percent sign                                                  |

`%s` is the safe choice when the type does not matter.
It shows an array as `[1, 2]`, a `bool` as `true`, and a `double` as `writeln` does, with six significant digits.

A specifier that does not fit its value, such as `%d` with a string, stops the program with a `FormatException`.
So does a format string that has more specifiers than there are values, or fewer.
`format!"..."`, with the format string after the `!`, makes the compiler check them instead:

```d
format!"%d-%s"(1, "x") // => "1-x"
```

The [Templates concept][concept-templates] explains the `!`.

## Width, precision and alignment

Between the `%` and the letter, a number sets the *width*, the least number of characters that the value takes up, padded with spaces:

```d
format("%5d|", 42)    // => "   42|"
format("%-5d|", 42)   // => "42   |"
format("%05d|", 42)   // => "00042|"
format("%10s|", "ab") // => "        ab|"
format("%-10s|", "cd") // => "cd        |"
```

- a `-` pads on the right instead of the left;
- a `0` pads a number with zeros.

For floating-point numbers, a `.` and a number give the *precision*, the number of digits after the decimal point, and the value is rounded:

```d
format("%.2f", 3.14159)   // => "3.14"
format("%8.2f|", 3.14159) // => "    3.14|"
format("%.0f", 2.5)       // => "2"
```

A `,` after the `%` groups the digits of a number in threes:

```d
format("%,d", 1234567) // => "1,234,567"
```

`%2$s` uses the second value, whatever its place, so a format string can repeat or reorder values: `format("%2$s %1$s", "a", "b")` is `"b a"`.

## `text`

[`text`][ref-phobos-text], from `std.conv`, joins any number of values, each shown as `%s` would show it, with nothing between them:

```d
import std.conv : text;

text("Hello, ", "Ann", "! You are ", 30) // => "Hello, Ann! You are 30"
```

It needs no format string, so it is the simplest way to build a message.
Use `format` when the number or the layout of the values matters.

## Printing

[`writefln`][ref-phobos-writefln], from `std.stdio`, formats in the same way as `format`, and prints the result with a new line:

```d
import std.stdio : writefln;

writefln("%s and %s", 1, "two"); // prints 1 and two
```

[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[ref-phobos-format]: https://dlang.org/phobos/std_format.html#format
[ref-phobos-text]: https://dlang.org/phobos/std_conv.html#text
[ref-phobos-writefln]: https://dlang.org/phobos/std_stdio.html#writefln
