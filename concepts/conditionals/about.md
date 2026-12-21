# About

## `if`, `else if` and `else`

An [`if` statement][ref-spec-if] runs a block of code only when a condition is true.
The condition goes in parentheses and is a `bool`, such as the result of a comparison from the [Numbers concept][concept-numbers].
A number is also accepted, and counts as true when it is not 0, but a comparison is clearer:

```d
int speed = 7;

if (speed > 5)
{
    // runs when speed is above 5
}
```

An `else` block runs when the condition is false, and `else if` tests another condition:

```d
int rate(int speed)
{
    if (speed == 0)
    {
        return 0;
    }
    else if (speed <= 4)
    {
        return 100;
    }
    else
    {
        return 90;
    }
}
```

```d
rate(0) // => 0
rate(3) // => 100
rate(9) // => 90
```

The conditions are tested in order, and only the first block whose condition is true runs.
So the second condition above does not need to say `speed > 0`: it is reached only when `speed` is not 0.
The `else` block runs when none of the conditions was true.

### Braces

A block is code between braces.
When a branch has only one statement, the braces may be left out, but this track always writes them, which is the safer habit: adding a second line to a branch without braces does not put it in the branch.

A function that returns a value must return on every path through it.
This is a compile error, because the function can reach its end without a `return`:

```d
int sign(int n)
{
    if (n > 0)
    {
        return 1;
    }
    else if (n < 0)
    {
        return -1;
    }
}
// Error: function `sign` no `return exp;` or `assert(0);` at end of function
```

The usual fix is a final `else`, or a `return` after the `if` statement.

### Combining conditions

Use the operators of the [Booleans concept][concept-booleans] to test several things at once:

```d
if (age >= 18 && age < 65)
{
    // ...
}
```

Short-circuit evaluation lets the first test guard the second:

```d
if (count != 0 && total / count > 10)
{
    // total / count is evaluated only when count is not 0
}
```

### A condition must be a value, not an assignment

`=` assigns, and `==` compares.
D refuses to compile an assignment used as a condition:

```d
if (speed = 5) // Error: assignment cannot be used as a condition, perhaps `==` was meant?
```

## The conditional operator

`condition ? a : b` is an expression: it is `a` when the condition is true, and `b` when it is false.
It is a short form of an `if` statement that chooses between two values:

```d
int level = speed > 5 ? 2 : 1;
```

Only the chosen branch is evaluated.
Use it for simple choices: when the branches are long, or when it nests inside another, an `if` statement is easier to read.

## Other ways to choose

When one value is compared with many others, the [Switch Statements concept][concept-switch-statements] gives a tidier way than a long chain of `else if`.

[concept-booleans]: https://exercism.org/tracks/d/concepts/booleans
[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[concept-switch-statements]: https://exercism.org/tracks/d/concepts/switch-statements
[ref-spec-if]: https://dlang.org/spec/statement.html#IfStatement
