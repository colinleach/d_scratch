# About

Sometimes a value may be missing: a search that finds nothing, a field that was not filled in, a lookup that fails.
Using a special number such as -1, or an empty string, for "nothing" is a habit that causes bugs, because the special value can be mistaken for a real one.

[`Nullable`][ref-phobos-nullable], from `std.typecons`, is a type that holds either a value or nothing.
`Nullable!int` is "an `int`, or nothing", where the `!` passes the type, as the [Templates concept][concept-templates] explains:

```d
import std.typecons : Nullable;

Nullable!int count;
```

A `Nullable` that is not given a value starts empty.

## Setting and testing

Assign a value of the type to fill it, and `nullify` to empty it again.
`isNull` tests whether it is empty:

```d
Nullable!int count;
count.isNull // => true

count = 5;
count.isNull // => false

count.nullify();
count.isNull // => true
```

`nullable(5)` makes a `Nullable!int` from a value, and `Nullable!int(5)` does the same.

## Getting the value out

`get` gives the value:

```d
count = 5;
count.get // => 5
```

Calling `get` on an empty `Nullable` is a mistake, and stops the program with an `AssertError`:

```text
core.exception.AssertError: Called `get' on null Nullable!int.
```

So test with `isNull` first, or give `get` a fallback, which it returns when the `Nullable` is empty:

```d
count.nullify();
count.get(0) // => 0, the fallback
```

`==` can compare a `Nullable` with a plain value, as in `count == 5`.
Anything else needs `get`: `count + 1` and `count < 6` do not compile, but `count.get + 1` does.

`writeln` shows the value of a `Nullable`, or `Nullable.null` when it is empty.

## Returning "nothing"

A function that may find nothing can return a `Nullable`, so that the caller has to deal with the case:

```d
import std.typecons : Nullable, nullable;

Nullable!int firstEven(int[] values)
{
    foreach (v; values)
    {
        if (v % 2 == 0)
        {
            return nullable(v);
        }
    }
    return Nullable!int.init; // empty
}
```

```d
firstEven([3, 4, 5]).get(-1) // => 4
firstEven([3, 5]).isNull     // => true
```

`Nullable!int.init` is the empty `Nullable`.

## `null` itself

D has a built-in `null`, but only some types can be null:

- a *class reference*, which the [Classes concept][concept-classes] covers, is null when it refers to no object;
- an array or a slice that has not been given a value is null, with length 0;
- `"x" in aa` for an [associative array][concept-associative-arrays] gives null when there is no such key;
- a *pointer* can be null.

Test for `null` with `is`, not `==`:

```d
int[] items;
items is null  // => true
```

An `int`, a `double` or a struct cannot be `null`, which is why `Nullable` exists.

The [Pointers concept][concept-pointers] says more about pointers.

[concept-associative-arrays]: https://exercism.org/tracks/d/concepts/associative-arrays
[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[concept-pointers]: https://exercism.org/tracks/d/concepts/pointers
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[ref-phobos-nullable]: https://dlang.org/phobos/std_typecons.html#Nullable
