# About

An [associative array][ref-spec-aa] holds *values* that are looked up by a *key*, instead of by a position.
It is built into D, and its type is written `ValueType[KeyType]`:

```d
int[string] ages = ["ada": 36, "bob": 41];
```

This is a mapping from `string` keys to `int` values.
Other languages call such a type a dictionary, a map or a hash table.
Every key appears once, and keys can be of most types: integers, strings, enums, and structs among them.

An associative array that is not given a value is empty.

## Looking up

```d
ages["ada"] // => 36
```

Looking up a key that is not there stops the program with a `RangeError`, so test first.
The `in` operator tells whether a key is present:

```d
"bob" in ages // a pointer to the value, which is not null
"zed" in ages // null
```

`in` does not give a `bool`: it gives a *pointer* to the value, or `null` when there is none.
A pointer is a reference to a value.
The [Pointers concept][concept-pointers] covers them in full, but this is the only use that you need here:

```d
if (auto age = "bob" in ages)
{
    // *age is the value, 41
}
```

`if (auto age = ...)` runs the block only when the key is found, and `*age` reads the value through the pointer.

When there is a value to use for a missing key, `.get` is shorter:

```d
ages.get("ada", -1) // => 36
ages.get("zed", -1) // => -1
```

## Adding, changing and removing

Assigning to a key adds it, or changes its value if it is already there:

```d
ages["cy"] = 29;  // adds
ages["ada"] = 37; // changes
```

`remove` takes out a key, and gives `true` if there was one:

```d
ages.remove("bob") // => true
ages.remove("bob") // => false, as it is already gone
```

An update such as `ages["cy"] += 1` on a missing key starts from the value type's initial value, 0 for an `int`, so that it adds the key with the value 1.
This is handy for counting, and is why a count can be kept without testing for the key first:

```d
int[string] counts;

foreach (word; ["a", "b", "a"])
{
    counts[word] += 1;
}
// counts is ["a": 2, "b": 1]
```

## Size, keys and values

```d
ages.length // => 2
ages.keys   // an array of the keys
ages.values // an array of the values
```

`.keys` and `.values` make new arrays, in the same order.

## Looping

`foreach` visits every entry, with the key and then the value:

```d
foreach (name, age; ages)
{
    // ...
}
```

With one variable, it loops over the values only.
`ages.byKey` loops over the keys.

## The order is unspecified

The entries are not kept in the order that they were added, or in any other order that you can rely on, and the order may differ between runs.
When the order matters, put the keys in an array and sort it:

```d
import std.algorithm.sorting : sort;

auto names = ages.keys;
names.sort();
```

The [Arrays concept][concept-arrays] covers arrays.

`writeln` prints an associative array as `["ada":36, "cy":29]`, in its own order too, so do not compare its output with a fixed string.
Comparing two associative arrays with `==` is correct: they are equal when they have the same keys with equal values.

[concept-arrays] covers arrays.

`writeln` prints an associative array as `["ada":36, "cy":29]`, in its own order too, so do not compare its output with a fixed string.
Comparing two associative arrays with `==` is correct: they are equal when they have the same keys with equal values.

## Keys are copied

A key that is a `string` is not copied, since a string cannot change.
For a key of a type that can change, the array stores its own copy, so changing the original later does not change the key.

[concept-arrays]: https://exercism.org/tracks/d/concepts/arrays
[concept-pointers]: https://exercism.org/tracks/d/concepts/pointers
[ref-spec-aa]: https://dlang.org/spec/hash-map.html
