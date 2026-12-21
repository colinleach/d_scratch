# Introduction

## Switch Statements

A `switch` statement compares one value with several others, and runs the code for the one that matches.
It can be clearer than a long chain of `else if`, when each test asks whether a value is equal to another one.
The value can be a whole number or a `string`:

```d
string planet(int position)
{
    switch (position)
    {
        case 1:
            return "Mercury";
        case 2:
            return "Venus";
        default:
            return "another planet";
    }
}
```

```d
planet(2) // => "Venus"
planet(7) // => "another planet"
```

- Each `case` gives a value to compare with, and ends with a colon.
- `default` runs when no case matches.
  Every `switch` needs a `default`, and leaving it out is a compile error.

### Several values for one case

A `case` can list several values, separated by commas.
A *case range* matches all the values from one to another, including both ends.
Note that `case` and a colon are written on both sides of the `..`:

```d
string season(int month)
{
    switch (month)
    {
        case 12, 1, 2:
            return "winter";
        case 3: .. case 5:
            return "spring";
        case 6: .. case 8:
            return "summer";
        case 9: .. case 11:
            return "autumn";
        default:
            return "unknown";
    }
}
```

Cases with no code of their own can also be written one after another, and they then share the code that follows:

```d
string kind(string day)
{
    switch (day)
    {
        case "Saturday":
        case "Sunday":
            return "weekend";
        default:
            return "weekday";
    }
}
```

### Leaving a case

The code of a case must not run on into the next case.
It has to end with a statement that leaves it, such as `return` or `break`, and otherwise the compiler reports an error.
`return` ends the function, while `break` leaves only the `switch`:

```d
string day = "Sunday";
int bonus = 0;

switch (day)
{
    case "Sunday":
        bonus = 10;
        break;
    default:
        break;
}

bonus // => 10
```
