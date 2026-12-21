# Introduction

## Immutability

### `const` and `immutable`

D can promise that data will not change, and the compiler enforces the promise.

- `immutable` data never changes, through any name.
- `const` data cannot be changed *through this name*, but may be changed through another one.

```d
immutable int answer = 42;
// answer = 43; // Error

int[] numbers = [1, 2, 3];
const int[] view = numbers;
// view[0] = 9; // Error
numbers[0] = 9; // fine: view[0] is now 9 too
```

Both apply to everything that the value refers to: the elements of a `const` array are `const`, and so are the fields of a `const` struct.

### Element types

With parentheses, the qualifier applies to the elements only, so the array can still be reassigned or appended to:

```d
const(int)[] window = [1, 2, 3];
window = window[1 .. $]; // fine
// window[0] = 5;        // Error
```

A `string` is an `immutable(char)[]`.
`.idup` makes a copy of an array with `immutable` elements.

### `const` methods

A method that does not change its object is marked `const` after its parameters.
Only such methods can be called on a `const` object:

```d
class Counter
{
    private int count;

    int get() const
    {
        return count;
    }
}
```

### Return types

A return type with parentheses stops the caller from changing what it is given:

```d
const(int[]) scores() const
```

A method can return a `ref`, a reference to a field instead of a copy.
`ref const(...)` lets the caller read it, but not change it:

```d
ref const(Point) origin() const
```
