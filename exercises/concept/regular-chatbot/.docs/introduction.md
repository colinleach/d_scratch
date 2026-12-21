# Introduction

## Regular Expressions

A *regular expression*, or regex, is a pattern that describes text of a particular shape.
D has them in `std.regex`.
Most characters in a pattern match themselves, and some have a special meaning:

| Pattern | Matches                                                             |
| ------- | ------------------------------------------------------------------- |
| `.`     | any one character, except a new line                                |
| `\d`    | a digit; `\w` a letter, digit or underscore; `\s` white space       |
| `[abc]` | one of `a`, `b` or `c`; `[a-z]` a range                              |
| `a*`    | zero or more `a`; `a+` one or more; `a?` zero or one                |
| `a{3}`  | three `a`                                                           |
| `^` `$` | the start and the end of the text                                   |
| `( )`   | a group, which is also *captured*                                   |

To match a character that has a special meaning, such as `.` or `(`, put a backslash before it.
Write a pattern as a raw string, `r"..."`, where a backslash is only a backslash.

### Finding a match

`regex` turns a pattern into a matcher, and `matchFirst` looks for its first match:

```d
import std.regex;

auto phone = regex(r"(\d+)-(\d+)");
auto m = matchFirst("call 555-1234 now", phone);

m.empty // => false, there was a match
m.hit   // => "555-1234"
m[1]    // => "555", the first group
```

With no match, `m.empty` is `true`, and `m.hit` must not be read: doing so stops the program.

A second argument to `regex` holds options: `"i"` ignores the case of letters:

```d
matchFirst("HELLO", regex("hello", "i")).empty // => false
```

### All the matches

`matchAll` gives a range of all the matches:

```d
foreach (found; matchAll("a1b22", regex(r"\d+")))
{
    // found.hit is "1", then "22"
}
```

### Replacing

`replaceAll` gives a new string with every match replaced.
In the replacement, `$1` and `$2` stand for the groups:

```d
replaceAll("a1b22", regex(r"\d+"), "#")                    // => "a#b#"
replaceAll("john smith", regex(r"(\w+) (\w+)"), "$2, $1")  // => "smith, john"
```
