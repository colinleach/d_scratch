# About

## The `string` type

A [`string`][ref-spec-strings] holds text.
It is written between double quotes, and it is an *array* of `char`, where each `char` is one byte of the text in the UTF-8 encoding.
Its elements are `immutable`, which means that a string cannot be changed in place, only replaced by a new one.
The [Chars concept][concept-chars] covers characters, and the [Arrays concept][concept-arrays] covers arrays.

```d
string greeting = "Hello";
```

A `string` that is not given a value is empty, with a length of 0.

### Literals

A string literal can contain escape sequences, which start with a backslash:

| Escape   | Meaning                         |
| -------- | ------------------------------- |
| `\n`     | a new line                      |
| `\t`     | a tab                           |
| `\"`     | a double quote                  |
| `\\`     | a backslash                     |
| `\u00e9` | the character with that Unicode number, here "é" |

Two other kinds of literal take every character as it stands, with no escapes, which is handy for backslashes:

```d
r"C:\temp\new" // a "raw" string
`C:\temp\new`  // the same, with backticks
```

## Length, indexing and slicing

`.length` is the number of `char`s in the string, which is the number of *bytes* in its UTF-8 encoding.
For plain English text, that is the number of characters, but not for text with accents, symbols or other alphabets:

```d
"hello".length // => 5
"héllo".length // => 6, as "é" takes two bytes
```

Indexing starts at 0 and gives a `char`.
Since a string is immutable, an assignment to one of its elements is a compile error.

```d
string word = "hello";
word[0]    // => 'h'
word[$ - 1] // => 'o'
```

Inside an index, `$` stands for the length of the string, so `word[$ - 1]` is the last character.
Indexing outside the string stops the program with an error.

A *slice* `s[a .. b]` is the part of a string from index `a` up to, but not including, index `b`:

```d
word[1 .. 3] // => "el"
word[2 .. $] // => "llo"
word[0 .. 0] // => "", which is empty
```

A slice does not copy the text: it shares it with the original, which is safe because neither can change.
The [Slices concept][concept-slices] has the details.

## Joining strings

The `~` operator joins two strings into a new one, and `~=` appends to a variable:

```d
string name = "World";
"Hello, " ~ name ~ "!" // => "Hello, World!"

string message = "Hello";
message ~= ", ";
message ~= name;
message // => "Hello, World"
```

`+` does not join strings.
The [String Formatting concept][concept-string-formatting] has a tidier way of building a string out of many parts.

## Comparing strings

`==` and `!=` compare the *contents* of two strings, not where they are stored.
`<`, `<=`, `>` and `>=` compare them in dictionary order of their bytes, so that every capital letter comes before every small letter:

```d
"abc" == "ab" ~ "c" // => true
"abc" < "abd"       // => true
"Zebra" < "apple"   // => true
```

## Functions for strings

The standard library has many functions for working with strings.
Each module must be imported, and `import std.string : indexOf, strip;` imports only the functions that follow the colon.
Examples from [`std.string`][ref-phobos-std-string]:

```d
import std.string : indexOf, strip;

indexOf("hello", "ll")  // => 2
indexOf("hello", "z")   // => -1, when the text is not found
strip("  hi \n")        // => "hi"
```

`indexOf` gives the index of the first match, or -1.
`strip` removes white space, such as spaces, tabs and new lines, from both ends.

From [`std.uni`][ref-phobos-std-uni], `toUpper` and `toLower` change the case of every letter:

```d
import std.uni : toLower, toUpper;

toUpper("hello") // => "HELLO"
toLower("HeLLo") // => "hello"
```

And [`startsWith`][ref-phobos-startswith], from `std.algorithm.searching`, tests the beginning of a string:

```d
import std.algorithm.searching : startsWith;

startsWith("hello", "he") // => true
```

These functions never change their argument: they give back a new string, or a slice of the old one.
Use the result:

```d
string name = "  Ada ";
name = strip(name);
```

## Strings and other types

A string of digits is not a number.
The [Type Conversion concept][concept-type-conversion] covers converting between them.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[concept-chars]: https://exercism.org/tracks/d/concepts/chars
[concept-slices]: https://exercism.org/tracks/d/concepts/slices
[concept-string-formatting]: https://exercism.org/tracks/d/concepts/string-formatting
[concept-type-conversion]: https://exercism.org/tracks/d/concepts/type-conversion
[ref-phobos-startswith]: https://dlang.org/phobos/std_algorithm_searching.html#startsWith
[ref-phobos-std-string]: https://dlang.org/phobos/std_string.html
[ref-phobos-std-uni]: https://dlang.org/phobos/std_uni.html
[ref-spec-strings]: https://dlang.org/spec/arrays.html#strings
