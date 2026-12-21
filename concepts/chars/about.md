# About

## Character types

D has three types for characters, which differ in the size of the unit that they hold:

| Type    | Size    | Holds                           |
| ------- | ------- | ------------------------------- |
| `char`  | 8 bits  | one UTF-8 code unit             |
| `wchar` | 16 bits | one UTF-16 code unit            |
| `dchar` | 32 bits | one whole Unicode code point    |

A *code point* is the number that Unicode gives to a character, such as 233 to "é".
Only a `dchar` is always a whole character.
A `char` holds a whole character only for the 128 characters of ASCII, such as the English letters, digits and punctuation; others, such as "é", take two to four `char`s.
This is why the length of a [string][concept-strings], which is an array of `char`, is not always the number of characters in it.

A character literal is written between single quotes, with the same escapes as in a string:

```d
char letter = 'a';
char newline = '\n';
dchar accented = 'é';
```

The literal's own type is the smallest of the three that can hold it, so `'a'` is a `char`, and `'é'` a `wchar`.
Assigning `'é'` to a `char` is a compile error, which is the compiler telling you that it needs more than one byte.
Use `dchar` for a single character that may not be ASCII.

An uninitialised `char` starts as 0xFF, which is not a valid character, and a `dchar` as 0xFFFF.
Like `nan`, it is meant to be a clear sign of a variable that was never set.

## Looping over a string

`foreach` over a string gives its `char`s, one byte at a time:

```d
foreach (c; "héllo")
{
    // c is a char: 'h', then the two bytes of 'é', then 'l', 'l', 'o'
}
```

To get whole characters, name the loop variable's type `dchar`, which makes `foreach` decode the UTF-8:

```d
foreach (dchar c; "héllo")
{
    // c is a dchar: 'h', 'é', 'l', 'l', 'o'
}
```

Use `dchar` whenever the text may not be ASCII.
The [Loops concept][concept-loops] covers `foreach`.

## Building a string

A character can be appended to a string with `~=`, whatever its type: D encodes a `dchar` into UTF-8 as it does:

```d
string result;

foreach (dchar c; "héllo")
{
    result ~= c;
}

result // => "héllo"
```

`~` cannot join a `string` and a `dchar`, and a `dchar` is not converted to a `string` by itself: `"-" ~ c` does not compile when `c` is a `dchar`.
Start with an empty string instead, and append to it with `~=`.

## Character arithmetic

A character is a number, and can be used as one, such as in a comparison:

```d
'a' < 'b' // => true
'a' + 1   // => 98, an int
```

Arithmetic gives an `int`, so a `cast` is needed to get a character back.
The [Numbers concept][concept-numbers] covers `cast`:

```d
cast(char) ('a' + 1) // => 'b'
cast(int) 'a'        // => 97
```

The digits and the letters have consecutive numbers, so `c - '0'` is the value of a digit character, and `c - 'a'` is a letter's place in the alphabet, for lower-case English letters.

## Testing and changing characters

Phobos has two modules of character functions:

- [`std.ascii`][ref-phobos-std-ascii] works on the ASCII characters only, and is fast and simple.
- [`std.uni`][ref-phobos-std-uni] works on all of Unicode: with it, `isAlpha('é')` and `isAlpha('α')` are true.

| Function       | Result                                                     |
| -------------- | ---------------------------------------------------------- |
| `isDigit(c)`   | whether `c` is a digit, `0` to `9` (`std.ascii` only)      |
| `isAlpha(c)`   | whether `c` is a letter                                    |
| `isUpper(c)`   | whether `c` is an upper-case letter                        |
| `isLower(c)`   | whether `c` is a lower-case letter                         |
| `isWhite(c)`   | whether `c` is white space, such as a space                |
| `toUpper(c)`   | `c` in upper case, or `c` itself                           |
| `toLower(c)`   | `c` in lower case, or `c` itself                           |

```d
import std.uni : isAlpha, toUpper;

isAlpha('é') // => true
toUpper('é') // => 'É'
```

Import the module that fits your text, naming the functions that you need.
Importing the same name from both modules at the top of a file makes a clash, and a call to it does not compile.
Inside a function, the compiler may silently choose one of the two, which can be the wrong one, so never import both.
`isDigit` exists only in `std.ascii`; `std.uni` has `isNumber`, which is also true for the digits of other alphabets.

`toUpper` and `toLower` also take a whole string, and give a new string, as the [Strings concept][concept-strings] shows.

[concept-loops]: https://exercism.org/tracks/d/concepts/loops
[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-phobos-std-ascii]: https://dlang.org/phobos/std_ascii.html
[ref-phobos-std-uni]: https://dlang.org/phobos/std_uni.html
