# Introduction

## Nullable

### Nullable values

Sometimes a value may be missing.
`Nullable`, from `std.typecons`, is a type that holds either a value or nothing.
`Nullable!int` is "an `int`, or nothing":

```d
import std.typecons : Nullable;

Nullable!int count;
count.isNull // => true

count = 5;
count.isNull // => false

count.nullify();
count.isNull // => true
```

A `Nullable` that is not given a value is empty.
`isNull` tests whether it is empty, and `nullify` empties it.
`Nullable!int(5)` makes one that holds a value, and `Nullable!int.init` is an empty one.

### Getting the value

`get` gives the value inside:

```d
count = 5;
count.get // => 5
```

Calling `get` on an empty `Nullable` stops the program with the error ``Called `get' on null Nullable!int``.
The line number in that message is in the library, not in your file.
So test with `isNull` first, or give `get` a fallback, which it returns when there is no value:

```d
count.nullify();
count.get(0) // => 0
```
