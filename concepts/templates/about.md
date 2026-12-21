# About

A *template* is code with a type left open, which the compiler fills in each time that the code is used with a particular type.
It lets one function or struct work with `int`, `double`, `string` and any other type, without being written again for each.

## Function templates

A function template has a second list of parameters, the *template parameters*, before the ordinary ones:

```d
T larger(T)(T a, T b)
{
    return a > b ? a : b;
}
```

`T` is a template parameter: a type, which is not yet known.
By convention, a single type is called `T`, with a capital, like any type.

```d
larger(1, 2)       // => 2, with T as int
larger("a", "b")   // => "b", with T as string
larger(1.5, 0.5)   // => 1.5, with T as double
```

The compiler works out `T` from the arguments, which is called *deduction*, and makes a version of the function for each type that is used.
This happens when the program is compiled, so a template is as fast as a function written for the type.

Where deduction is not possible, or not what is wanted, pass the type with `!`:

```d
larger!long(1, 2) // => 2, with T as long, not int
```

`name!arg` is the way to pass a template argument, and `name!(a, b)` passes several.
You may have met it in `to!int(...)`, from the [Type Conversion concept][concept-type-conversion], or in `Nullable!int`, from the [Nullable concept][concept-nullable].
A single-token argument can leave out the parentheses.

If the arguments do not fit one `T`, the compiler says so:

```d
larger(1, "a") // Error: template `larger` is not callable using argument types `!()(int, string)`
```

A call can also fail inside the body, when the type does not support what the body does.
For a struct `S` with no `>`, `larger(S(), S())` gives `no operator > for type S`.
A constraint, below, turns that into a clearer error at the call.

## Constraints

An `if` after the parameters restricts the types that a template accepts:

```d
import std.traits : isNumeric;

T sumAll(T)(T[] values)
if (isNumeric!T)
{
    T total = 0;

    foreach (v; values)
    {
        total += v;
    }

    return total;
}
```

```d
sumAll([1, 2, 3])    // => 6
sumAll([1.5, 2.5])   // => 4
sumAll(["a", "b"])   // Error: template `sumAll` is not callable using argument types `!()(string[])`
```

`isNumeric!T` is a template too: [`std.traits`][ref-phobos-std-traits] has many such tests of a type, which give `true` or `false` when the program is compiled.
The constraint is the condition that must be true for the template to be used with that type, and it turns a long error from inside the function into a short one at the call.

## Struct templates

A struct or class can have template parameters too, which are always given with `!`:

```d
struct Pair(A, B)
{
    A first;
    B second;
}
```

```d
Pair!(int, string) p = Pair!(int, string)(1, "x");
p.first  // => 1
p.second // => "x"
```

Each combination of types is a different type: `Pair!(int, string)` and `Pair!(string, int)` cannot be assigned to each other.
For a type used often, `alias` gives a short name:

```d
alias IdName = Pair!(int, string);
```

A struct template's arguments are not deduced from a constructor call, so they are written out, or an ordinary function that makes the value, such as `tuple` in the [Tuples concept][concept-tuples], is used.

## Other uses

Templates are also behind the `!` of `map!(x => x + 1)`, which takes a function as a template argument, and of the operator functions of the [Operator Overloading concept][concept-operator-overloading].
The [Compile-time concept][concept-compile-time] shows more of what can be done when the program is compiled.

[concept-compile-time]: https://exercism.org/tracks/d/concepts/compile-time
[concept-nullable]: https://exercism.org/tracks/d/concepts/nullable
[concept-operator-overloading]: https://exercism.org/tracks/d/concepts/operator-overloading
[concept-tuples]: https://exercism.org/tracks/d/concepts/tuples
[concept-type-conversion]: https://exercism.org/tracks/d/concepts/type-conversion
[ref-phobos-std-traits]: https://dlang.org/phobos/std_traits.html
