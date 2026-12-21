# Introduction

## Tuples

A *tuple* groups a fixed number of values, which may have different types, into one value.
D's tuple is the `Tuple` type from `std.typecons`, and the function `tuple` makes a value.
The types of the elements are given after a `!`:

```d
import std.typecons : Tuple, tuple;

Tuple!(int, string) entry = tuple(1, "one");
```

The elements are numbered from 0:

```d
entry[0] // => 1
entry[1] // => "one"
```

The number between the brackets must be a constant, since each element can have its own type.

### Named fields

A name in a string after each type lets the element be read by name.
`alias` gives a long type a short name of your own:

```d
alias Person = Tuple!(string, "name", int, "age");

Person ann = Person("Ann", 36);

ann.name // => "Ann"
ann.age  // => 36
ann[0]   // => "Ann"
```

Here `Person("Ann", 36)` makes a tuple of that type, giving the elements in order.
To return a tuple whose fields have names, use the name of its type in this way: `tuple("Ann", 36)` is of a different type, without names, and does not compile there.
A variable declared as `Person empty;`, or the value `Person.init`, has each element at its initial value, such as `""` for a `string` and 0 for an `int`.

### Comparing

Two tuples are equal, with `==`, when all their elements are equal.

### Returning several values

A function can return a tuple, and so give several results at once:

```d
Tuple!(int, "quotient", int, "remainder") divide(int a, int b)
{
    return typeof(return)(a / b, a % b);
}

divide(17, 5).quotient // => 3
```

`typeof(return)` stands for the function's return type, which saves writing it again.

### Passing the elements on

`.expand` turns a tuple into its separate values, where a call needs them as separate arguments:

```d
import std.format : format;

format("%s is %d", ann.expand) // => "Ann is 36"
```
