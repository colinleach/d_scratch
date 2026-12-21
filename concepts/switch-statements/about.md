# About

A [`switch` statement][ref-spec-switch] compares one value with several others, and runs the code for the one that matches.
It is a tidier alternative to a long chain of `else if` from the [Conditionals concept][concept-conditionals] when each test is "is it equal to".

```d
string describe(int cards)
{
    switch (cards)
    {
        case 1:
            return "one";
        case 2:
            return "two";
        default:
            return "many";
    }
}
```

```d
describe(2) // => "two"
describe(9) // => "many"
```

- The value in parentheses is compared with each `case` in turn.
- A `case` ends with a colon, and the code for it follows.
  Except in the last case, that code must end with a `break`, a `return` or another statement that leaves the `case`, as described below.
- `default` runs when no case matched.

## Strings

`switch` works on integers, characters and enums, and also on strings, which are compared by their contents:

```d
int points(string rank)
{
    switch (rank)
    {
        case "ace":
            return 11;
        case "king":
        case "queen":
        case "jack":
            return 10;
        default:
            return 0;
    }
}
```

## Several values, and ranges

A `case` can list several values, separated by commas, and a *case range* matches a whole run of values, with its first and last values both included:

```d
string size(int n)
{
    switch (n)
    {
        case 1, 2, 3:
            return "small";
        case 4: .. case 9:
            return "medium";
        default:
            return "large";
    }
}
```

```d
size(2)  // => "small"
size(9)  // => "medium"
size(10) // => "large"
```

No two cases may have the same value, which the compiler checks.

## No accidental fall-through

In C, C++ and Java, the code for one case flows on into the next unless it ends with `break`, which is a common source of bugs.
D refuses to compile a case that can run on into another one, unless it is empty, as `case "king":` and `case "queen":` above are:

```d
switch (n)
{
    case 1:
        count++;
    case 2:      // Error: switch case fallthrough - use 'goto case;' if intended
        count++;
        break;
    default:
        break;
}
```

When fall-through is what you want, say so with `goto case;`, which continues with the next case.
`goto case 5;` or `goto case "a";` jumps to a particular one, and `goto default;` to the default.
These are rarely needed.

`break` leaves the `switch`.
It is how a case with nothing to return finishes:

```d
switch (rank)
{
    case "ace":
        bonus += 1;
        break;
    default:
        break;
}
```

## `default` is required

A `switch` with no `default` is a compile error, so that a value nobody thought of cannot silently do nothing.
If nothing should happen, write `default: break;`; if the other values cannot happen, `default: assert(false);` says so.

The [Enums concept][concept-enums] covers `final switch`, which is for the case where every value of an enum has its own case, so that no `default` is needed.

[concept-conditionals]: https://exercism.org/tracks/d/concepts/conditionals
[concept-enums]: https://exercism.org/tracks/d/concepts/enums
[ref-spec-switch]: https://dlang.org/spec/statement.html#SwitchStatement
