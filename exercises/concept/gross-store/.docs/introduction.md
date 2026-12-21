# Introduction

## Associative Arrays

An *associative array* holds values that are looked up by a key, instead of by a position.
Other languages call it a dictionary or a map.
Its type is written `ValueType[KeyType]`, so `int[string]` maps `string` keys to `int` values:

```d
int[string] ages = ["ada": 36, "bob": 41];

ages["ada"] // => 36
ages.length // => 2
```

An associative array that is not given a value is empty.

### Changing the entries

Assigning to a key adds it, or changes its value if it is already there.
`remove` takes a key out:

```d
ages["cy"] = 29;   // adds
ages["ada"] = 37;  // changes
ages.remove("bob");
```

`ages["dot"] += 1` on a key that is not there starts from 0, and so adds it with the value 1.

### Missing keys

Reading a key that is not there stops the program with a `RangeError`.
The `in` operator tests whether a key is present, and `!in` whether it is missing:

```d
if ("ada" in ages)
{
    // the key is there
}

if ("zed" !in ages)
{
    // the key is not there
}
```

`in` does not give a `bool`, but a *pointer* to the value, or `null` when there is none, so `return key in ages;` does not compile in a function that returns a `bool`.
A pointer says where a value is kept, and `*` reads the value there, which saves looking it up again:

```d
if (auto age = "ada" in ages)
{
    // *age is 37
}
```

When there is a sensible value for a missing key, `.get` is shorter:

```d
ages.get("cy", -1)  // => 29
ages.get("zed", -1) // => -1
```

### Looping, keys and values

`foreach` with two variables visits each key and its value:

```d
foreach (name, age; ages)
{
    // ...
}
```

With one variable, it visits the values only.
`ages.keys` and `ages.values` give new arrays of the keys and of the values.

The entries are in no particular order.
When the order matters, sort an array of the keys:

```d
import std.algorithm.sorting : sort;

string[] names = ages.keys;
sort(names); // names is ["ada", "cy"]
```

### Passing to functions

Declare a parameter `ref` when a function is to add to or remove from the caller's associative array:

```d
void addPerson(ref int[string] ages, string name)
{
    ages[name] = 0;
}
```
