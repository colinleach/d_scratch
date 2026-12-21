# About

An [`enum`][ref-spec-enum] is a type with a small, fixed set of named values, its *members*:

```d
enum Color
{
    red,
    green,
    blue,
}

Color paint = Color.green;
```

A member is always written with the enum's name: `Color.red`.
By convention, the type is in PascalCase, and the members in camelCase.
The trailing comma after the last member is allowed, and makes adding another member a one-line change.

`writeln` prints a member by its name:

```d
writeln(Color.blue); // prints blue
```

A variable of an enum type that is not given a value starts as its first member, `Color.red` above.

## Values

Each member has an integer value.
They start at 0 and go up by one, unless a member is given its own value, from which the count continues:

```d
enum Weekday
{
    mon = 1,
    tue,
    wed,
}
```

Here `mon` is 1, `tue` is 2, and `wed` is 3.

The integers are of the enum's *base type*, which is `int` unless the enum says otherwise:

```d
enum Level : ubyte
{
    low = 10,
    mid = 20,
    high = 30,
}
```

The [Integer Types concept][concept-integer-types] covers `ubyte`, an unsigned 8-bit type.

## Converting

An enum member converts to its base type without any help, but an integer needs a `cast` to become an enum member:

```d
int n = Weekday.wed;        // => 3
Weekday day = cast(Weekday) 2; // => Weekday.tue
// Weekday other = 2;       // Error: cannot implicitly convert expression `2` of type `int` to `Weekday`
```

A `cast` does not check that the number is the value of any member: `cast(Weekday) 9` is accepted, and is not a valid `Weekday`.
Check the number first, or use `to` from the [Type Conversion concept][concept-type-conversion], which throws an exception for a number that no member has.

Members of one enum can be compared with `==`, and with `<` and the others, which compare their values:

```d
Color.red == Color.red   // => true
Color.green < Color.blue // => true
```

## Properties

Every enum has some properties:

```d
Color.min  // => Color.red, the member with the smallest value
Color.max  // => Color.blue, the one with the largest
Color.init // => Color.red, the first member
```

To go through all the members, use `EnumMembers` from [`std.traits`][ref-phobos-enummembers]:

```d
import std.traits : EnumMembers;

foreach (c; EnumMembers!Color)
{
    // c is Color.red, then Color.green, then Color.blue
}
```

`foreach`, from the [Loops concept][concept-loops], visits each member in turn.

The `!` passes the enum to `EnumMembers` as an argument at compile time; the [Templates concept][concept-templates] explains it.

## `switch` and `final switch`

A [`switch`][concept-switch-statements] on an enum can name each member as a `case`.
A `final switch` is the version for this case: it has no `default`, and the compiler requires a case for every member:

```d
string describe(Color c)
{
    final switch (c)
    {
        case Color.red:
            return "warm";
        case Color.green:
        case Color.blue:
            return "cool";
    }
}
```

If a member is missing, the code does not compile:

```text
Error: missing cases for `enum` members in `final switch`:
       `blue`
```

So when a member is added to the enum, the compiler points to every `final switch` that needs a new case.
This is the main reason to use one.

## Manifest constants

An `enum` with no name, and one value, declares a constant, as the [Basics concept][concept-basics] showed:

```d
enum maxSpeed = 100;
```

This is not a new type: `maxSpeed` is an `int`.
The name is camelCase, as for any other value.

The value of such a constant is worked out by the compiler, even when it comes from a function, as the [Compile-time concept][concept-compile-time] shows.

[concept-basics]: https://exercism.org/tracks/d/concepts/basics
[concept-compile-time]: https://exercism.org/tracks/d/concepts/compile-time
[concept-integer-types]: https://exercism.org/tracks/d/concepts/integer-types
[concept-loops]: https://exercism.org/tracks/d/concepts/loops
[concept-switch-statements]: https://exercism.org/tracks/d/concepts/switch-statements
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[concept-type-conversion]: https://exercism.org/tracks/d/concepts/type-conversion
[ref-phobos-enummembers]: https://dlang.org/phobos/std_traits.html#EnumMembers
[ref-spec-enum]: https://dlang.org/spec/enum.html
