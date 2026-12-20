# About

A *regular expression*, or regex, is a pattern that describes a set of strings.
It finds text of a particular shape, such as a phone number, and can take it apart or change it.
D has them in [`std.regex`][ref-phobos-std-regex].

## Patterns

Most characters in a pattern match themselves.
Some have a special meaning:

| Pattern | Matches                                                  |
| ------- | -------------------------------------------------------- |
| `.`     | any one character                                        |
| `\d`    | a digit; `\w` a letter, digit or underscore; `\s` white space |
| `[abc]` | one of the characters `a`, `b` or `c`; `[a-z]` a range    |
| `a*`    | zero or more `a`; `a+` one or more; `a?` zero or one     |
| `a{2,3}` | two or three `a`                                        |
| `^` `$` | the start and the end of the text                        |
| `a\|b`  | `a` or `b`                                               |
| `( )`   | a group, which is also *captured*                        |

To match a character that has a meaning, such as `.` or `(`, put a backslash in front of it: `\.`.

Backslashes are common in patterns, so write the pattern as a raw string, `r"..."` or with backticks, where a backslash is only a backslash:

```d
import std.regex;

auto phone = regex(r"(\d+)-(\d+)");
```

## Finding a match

[`matchFirst`][ref-phobos-matchfirst] looks for the first match in a string, and gives its *captures*:

```d
auto m = matchFirst("call 555-1234 now", phone);

m.empty   // => false, there was a match
m.hit     // => "555-1234", the whole match
m[1]      // => "555", the first group
m[2]      // => "1234"
m.pre     // => "call ", the text before the match
m.post    // => " now", the text after
```

With no match, `m.empty` is true, and the other members must not be used.
A match can also be tested directly, which is convenient in an `if`:

```d
if (auto m = matchFirst(text, phone))
{
    // use m
}
```

A group can have a name, with `(?P<name>...)`, which is used as an index:

```d
auto date = matchFirst("2024-03", regex(`(?P<year>\d+)-(?P<month>\d+)`));
date["year"]  // => "2024"
```

## All the matches

[`matchAll`][ref-phobos-matchall] gives a range of the matches, which `foreach` loops over, as the [Ranges concept][concept-ranges] describes:

```d
foreach (m; matchAll("a1b22c333", regex(`\d+`)))
{
    // m.hit is "1", then "22", then "333"
}
```

## Replacing and splitting

[`replaceAll`][ref-phobos-replaceall] gives a new string with every match replaced; `replaceFirst` replaces only the first.
In the replacement, `$1` and `$2` stand for the groups, and `$&` for the whole match:

```d
replaceAll("a1b22", regex(`\d+`), "#")                           // => "a#b#"
replaceAll("john smith", regex(`(\w+) (\w+)`), "$2, $1")         // => "smith, john"
```

[`splitter`][ref-phobos-splitter] cuts a string at each match, and gives a range of the pieces:

```d
import std.array : array;

splitter("a, b,c", regex(`,\s*`)).array // => ["a", "b", "c"]
```

## Options

A second argument to `regex` holds flags, such as `"i"`, which ignores the case of letters:

```d
regex("hello", "i") // matches "Hello", "HELLO" and "hello"
```

## Compiled when the program is compiled

`regex` turns a pattern into a matcher while the program runs, and a mistake in the pattern throws an exception at that point.
[`ctRegex`][ref-phobos-ctregex] does it while the program is compiled, so a bad pattern is a compile error, and the matching is faster:

```d
enum phoneCt = ctRegex!`(\d+)-(\d+)`;
```

The `!` passes the pattern as a template argument, as in the [Templates concept][concept-templates].
`ctRegex` is slow to compile, so use it only for patterns that are used a great deal.

## Take care

A regex is hard to read.
When plain functions of the [Strings concept][concept-strings], such as `indexOf` and `startsWith`, do the job, use them.

[concept-ranges]: https://exercism.org/tracks/d/concepts/ranges
[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[ref-phobos-ctregex]: https://dlang.org/phobos/std_regex.html#ctRegex
[ref-phobos-matchall]: https://dlang.org/phobos/std_regex.html#matchAll
[ref-phobos-matchfirst]: https://dlang.org/phobos/std_regex.html#matchFirst
[ref-phobos-replaceall]: https://dlang.org/phobos/std_regex.html#replaceAll
[ref-phobos-splitter]: https://dlang.org/phobos/std_regex.html#splitter
[ref-phobos-std-regex]: https://dlang.org/phobos/std_regex.html
