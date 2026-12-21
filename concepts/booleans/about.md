# About

## The `bool` type

[`bool`][ref-spec-basic-types] is the type of values that are either true or false.
Its two values are written `true` and `false`:

```d
bool isReady = true;
bool hasFinished = false;
```

A `bool` that is not given a value starts as `false`:

```d
bool flag;
flag // => false
```

`writeln` prints a `bool` as `true` or `false`.

## Logical operators

Three operators combine `bool` values:

| Operator | Meaning | Example           | Result  |
| -------- | ------- | ----------------- | ------- |
| `!`      | not     | `!true`           | `false` |
| `&&`     | and     | `true && false`   | `false` |
| `\|\|`   | or      | `true \|\| false` | `true`  |

The values that an operator works on are called its *operands*.
`!` has one operand, and gives the opposite value.
`a && b` is true only when both operands are true, and `a || b` is true when at least one of them is.

```d
bool hasKey = true;
bool isLocked = false;

hasKey && !isLocked // => true
```

### Precedence

`!` is applied first, then `&&`, then `||`.
This is the same order as in C, Java, JavaScript and C#.
Parentheses change it:

```d
true || false && false   // => true, as true || (false && false)
(true || false) && false // => false
!true && false           // => false, as (!true) && false
```

Extra parentheses do no harm, and often make an expression easier to read, even where the order is already right.

### Short-circuit evaluation

`&&` and `||` evaluate their right operand only when the left one does not already decide the result:

- in `a && b`, if `a` is false, the result is false, and `b` is not evaluated;
- in `a || b`, if `a` is true, the result is true, and `b` is not evaluated.

This matters when evaluating the right operand has an effect, such as printing.
The function [`writeln`][ref-phobos-std-stdio], from the Phobos module `std.stdio`, prints a line of text.
(`"checked"` is a string, which the [Strings concept][concept-strings] covers; here it is only the text to print.)

```d
import std.stdio;

bool noisy(bool value)
{
    writeln("checked");
    return value;
}

false && noisy(true) // => false, and prints nothing
true && noisy(true)  // => true, and prints "checked"
```

It also means that the left operand can protect the right one: the right operand is evaluated only when it is safe to do so.
The [Conditionals concept][concept-conditionals] has an example.

## Other operators on `bool`

`&` and `|` also work on `bool` values, and give the same results as `&&` and `||`, but always evaluate both operands.
They are *bitwise* operators, which the [Bitwise Operations concept][concept-bitwise-operations] covers.
Use `&&` and `||` for logic.

The [Numbers concept][concept-numbers] covers the comparison operators, such as `<` and `==`, which give a `bool`.

## Booleans in tests

`assert` takes a `bool`, and fails when it is false, so `assert(isReady && !isLocked);` checks both at once.

[concept-bitwise-operations]: https://exercism.org/tracks/d/concepts/bitwise-operations
[concept-conditionals]: https://exercism.org/tracks/d/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-phobos-std-stdio]: https://dlang.org/phobos/std_stdio.html
[ref-spec-basic-types]: https://dlang.org/spec/type.html#basic-data-types
