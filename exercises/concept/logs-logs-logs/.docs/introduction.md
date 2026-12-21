# Introduction

## Enums

The [Basics concept][concept-basics] used `enum` to name one constant.
With a name and braces, it declares a new type, which has a small, fixed set of named values, its *members*:

```d
enum Size
{
    small,
    medium,
    large,
}
```

A member is written with the name of its enum, such as `Size.medium`.
Members can be compared with `==`, and with `<`, `>=` and the others, which compare their values.

### Values

Each member has an `int` value.
The values start at 0 and go up by one, unless a member is given its own value, from which the count continues:

```d
enum Coin
{
    penny = 1,
    nickel = 5,
    dime = 10,
}
```

Every enum has the properties `.min` and `.max`, its members with the smallest and largest values, and `.init`, its first member:

```d
Coin.max  // => Coin.dime
Coin.init // => Coin.penny
```

### Converting

A member can be used as an `int` without any help.
The other way round needs a `cast`:

```d
int value = Coin.nickel;    // => 5
Coin coin = cast(Coin) 10;  // => Coin.dime
```

A `cast` does not check the number: `cast(Coin) 3` is accepted, although no member has that value.
Check a number before you cast it: a value that no member has stops the program when it reaches a `final switch`, described next.

### `final switch`

A `switch` on an enum can name its members in the `case` lines.
A `final switch` has no `default`, and the compiler requires a case for every member:

```d
int legs(Size size)
{
    final switch (size)
    {
        case Size.small:
            return 3;
        case Size.medium:
        case Size.large:
            return 4;
    }
}
```

If a member is added to the enum later, the compiler points out each `final switch` that has no case for it.

### Names

Enum types are named in PascalCase, and members in camelCase.
A keyword cannot be a name, so D code often adds an underscore to such a name, as in `default_`.

[concept-basics]: https://exercism.org/tracks/d/concepts/basics
