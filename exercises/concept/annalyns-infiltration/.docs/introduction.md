# Introduction

## Booleans

### The `bool` type

`bool` is the type of values that are either true or false.
Its two values are written `true` and `false`, and it is used for parameters, variables and return types in the same way as `int`:

```d
bool isReady = true;
```

### Logical operators

Three operators work with `bool` values:

| Operator | Meaning | The result is true when         |
| -------- | ------- | ------------------------------- |
| `!`      | not     | the value after it is false     |
| `&&`     | and     | both sides are true             |
| `\|\|`   | or      | at least one of the sides is true |

```d
bool hasKey = true;
bool isLocked = false;

!hasKey             // => false
hasKey && isLocked  // => false
hasKey || isLocked  // => true
hasKey && !isLocked // => true
```

A logical expression is a value like any other, so a function can return it:

```d
bool canEnter(bool hasKey, bool isLocked)
{
    return hasKey || !isLocked;
}
```

### Precedence

When an expression has several operators, `!` is applied first, then `&&`, then `||`.
So `!hasKey && isLocked` means `(!hasKey) && isLocked`.
Parentheses change the order, and can make an expression easier to read:

```d
true || false && false   // => true
(true || false) && false // => false
```

### Short-circuit evaluation

`&&` and `||` work from left to right, and stop as soon as the result is known.
Where `b` is any `bool` value, the result of `false && b` is false, and the result of `true || b` is true.
In both cases `b` is not evaluated: its value is never worked out.

### Tests of `bool` values

A test of a function that returns a `bool` needs no `==`, since `assert` takes a `bool`:

```d
assert(canEnter(true, true));   // the result must be true
assert(!canEnter(false, true)); // the result must be false
```
