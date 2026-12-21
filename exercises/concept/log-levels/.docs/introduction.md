# Introduction

## Strings

### The `string` type

A `string` holds text, and is written between double quotes:

```d
string greeting = "Hello";
```

A backslash starts an *escape sequence*, for characters that are hard to type, such as `\n` for a new line, `\r` for a carriage return, `\t` for a tab, and `\"` for a double quote.

A string is a sequence of `char` values, where each `char` is one byte of the text.
For plain English text, each character is one `char`.
The contents of a string cannot be changed, but a variable can be given a new string.

### Length, indexing and slicing

`.length` is the number of `char` values in a string, and indexing starts at 0:

```d
string word = "hello";
word.length // => 5
word[0]     // => 'h', a single char, not a string
```

A `char` is written between single quotes, so compare it with another `char`: `word[0] == 'h'` is true.
Comparing it with a string, as in `word[0] == "h"`, is a compile error.

A *slice* `s[a .. b]` is the part of a string from index `a` up to, but not including, index `b`.
The result is a `string`.
Inside the brackets, `$` stands for the length of the string:

```d
word[1 .. 3] // => "el"
word[2 .. $] // => "llo"
```

An index outside the string stops the program with an error.

### Joining and comparing

`~` joins two strings into a new one, and `~=` appends to a variable.
`==` and `!=` compare the contents of strings:

```d
string name = "Ada";
"Hello, " ~ name       // => "Hello, Ada"
name ~= "!";           // name is now "Ada!"
name == "Ada" ~ "!"    // => true
```

### Functions for strings

The standard library has many functions for strings, in several modules.
Each one has to be imported:

```d
import std.algorithm.searching : startsWith;
import std.string : indexOf, strip;
import std.uni : toLower, toUpper;
```

```d
indexOf("hello", "ll")    // => 2
indexOf("hello", "z")     // => -1, as the text is not found
strip("  hi \r\n")        // => "hi"
toUpper("hello")          // => "HELLO"
toLower("HeLLo")          // => "hello"
startsWith("hello", "he") // => true
```

- `indexOf` gives the index where the second string first appears in the first one.
- `strip` removes white space, such as spaces and new lines, from both ends.
- `toUpper` and `toLower` change the case of the letters.
- `startsWith` tests whether the first string begins with the second.

None of these changes the string that it is given, so use the result.

### Printing a value

`writeln`, from `std.stdio`, prints its arguments and ends the line, which helps to find a mistake:

```d
import std.stdio : writeln;

writeln("The word is ", word); // prints: The word is hello
```

You can use it inside any function while you work on it.
What it prints appears with the messages from the tests.

The numbers that `.length` and `indexOf` give are not of type `int`, but of larger integer types.
To keep one in a variable, declare the variable with `auto`, since `int` is a compile error here:

```d
auto position = indexOf("hello", "ll");
"hello"[position .. $] // => "llo"
```
