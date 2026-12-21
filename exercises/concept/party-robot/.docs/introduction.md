# Introduction

## String Formatting

### `format`

`format`, from `std.format`, builds a string from a *format string* and some values.
Each `%` followed by a letter in the format string is a *specifier*, which is replaced by the next value:

```d
import std.format : format;

format("%s has %d cats", "Ann", 3) // => "Ann has 3 cats"
```

| Specifier | Shows the value as                                |
| --------- | ------------------------------------------------- |
| `%s`      | text, as `writeln` would show it, whatever it is  |
| `%d`      | a whole number                                    |
| `%f`      | a number with a decimal point                     |
| `%%`      | a percent sign, and uses no value                 |

A specifier that does not fit its value, such as `%d` with a string, is an error when the program runs.

### Width and precision

A number between the `%` and the letter is the *width*, the least number of characters that the value takes up.
The value is padded with spaces on the left, or on the right if there is a `-`.
A `0` pads a number with zeros:

```d
format("%5d|", 42)    // => "   42|"
format("%-5d|", 42)   // => "42   |"
format("%05d|", 42)   // => "00042|"
```

For a floating-point number, a `.` and a number give the *precision*, the number of digits after the decimal point, and the value is rounded:

```d
format("%.2f", 3.14159) // => "3.14"
```

A `,` groups the digits of a whole number in threes:

```d
format("%,d", 1234567) // => "1,234,567"
```

### `text`

`text`, from `std.conv`, joins any number of values, with nothing between them.
It needs no format string:

```d
import std.conv : text;

text("Room ", 12, " is free") // => "Room 12 is free"
```

### `writefln`

`writefln`, from `std.stdio`, formats in the same way as `format`, and prints the result on its own line.
