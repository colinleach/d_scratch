# Introduction

## Chars

### Characters

A character is written between single quotes, such as `'a'`, `'7'` or `'-'`.
D has three types for characters:

- `char` is one byte, which is enough for an ASCII character, such as an English letter, a digit or a punctuation mark;
- `wchar` is two bytes;
- `dchar` is four bytes, and holds any Unicode character, such as `'é'`, `'α'` or `'😀'`.

Use `dchar` for a single character that may not be ASCII.

### Comparing characters

Every character has a number, and characters can be compared like numbers.
The letters of an alphabet have consecutive numbers, in order, so two comparisons can test whether a character is in a range:

```d
dchar c = 'e';
'a' <= c && c <= 'j' // => true
```

Arithmetic on a character gives an `int`, and a `cast` turns it back into a character:

```d
cast(char) ('a' + 1) // => 'b'
```

### Looping over a string

A `string` is made of `char`s, and a character that is not ASCII takes several of them.
To get whole characters, give the loop variable of `foreach` the type `dchar`:

```d
int countCommas(string text)
{
    int count = 0;

    foreach (dchar c; text)
    {
        if (c == ',')
        {
            count++;
        }
    }

    return count;
}
```

### Building a string

A `string` that is not given a value is empty.
`~=` appends a character to a string, and works with all three character types:

```d
string result;
result ~= 'α';
result ~= '!';
result // => "α!"
```

`~` cannot join a `string` and a `dchar`, and a `dchar` is not converted to a `string` by itself: `"-" ~ c` does not compile when `c` is a `dchar`.
Start with an empty string instead, and append to it with `~=`.

### Testing and changing characters

The module `std.uni` has functions that work with all Unicode characters:

| Function     | Result                                                   |
| ------------ | -------------------------------------------------------- |
| `isAlpha(c)` | whether `c` is a letter                                  |
| `isUpper(c)` | whether `c` is a capital letter                          |
| `isWhite(c)` | whether `c` is white space, such as a space or a tab     |
| `toUpper(c)` | the capital form of `c`, or `c` itself if there is none  |
| `toLower(c)` | the small form of `c`, or `c` itself if there is none    |

```d
import std.uni : isAlpha, toUpper;

isAlpha('é') // => true
toUpper('é') // => 'É'
```

To test for a digit, `0` to `9`, use `isDigit` from the module `std.ascii`:

```d
import std.ascii : isDigit;

isDigit('7') // => true
```

Both modules have functions called `isUpper`, `toUpper` and so on.
Name the functions that you want after the colon, as above: if you import the whole of both modules, a call to one of these names is a compile error, because the compiler cannot tell which one you mean.
