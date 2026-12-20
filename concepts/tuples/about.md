# About

A *tuple* groups a fixed number of values, which may be of different types, into one value.
It is a way to give several results, or to keep related values together, without declaring a [struct][concept-structs] for them.

D's tuple is the `Tuple` type from [`std.typecons`][ref-phobos-tuple].
The types are given after a `!`, as the [Templates concept][concept-templates] explains, and the function `tuple` makes a value:

```d
import std.typecons : Tuple, tuple;

Tuple!(int, string) entry = tuple(1, "one");
auto same = tuple(1, "one"); // the type is worked out
```

## Reading the elements

The elements are numbered from 0, and read with an index that must be a constant, since each element can have a different type:

```d
entry[0] // => 1
entry[1] // => "one"
entry.length // => 2
```

An index that is not a constant, such as a variable, is a compile error.

## Named fields

Giving a name to each type, in a string after it, lets the elements be read by name as well as by number:

```d
alias Person = Tuple!(string, "name", int, "age");

auto ann = Person("Ann", 36);
ann.name // => "Ann"
ann.age  // => 36
ann[0]   // => "Ann"
```

The names make code easier to read, and are part of the type.

## Printing and comparing

`writeln` prints a tuple with its type and its values, as in `Tuple!(int, string)(1, "one")`.

Tuples can be compared with `==`, which is true when every element is equal, and with `<` and the others, which compare the first elements, then the next ones:

```d
tuple(1, "a") == tuple(1, "a") // => true
tuple(1, 2) < tuple(1, 3)      // => true
```

## Returning several values

A function can return a tuple, which is a different way, from the `out` parameters of the [Functions concept][concept-functions], to give several results:

```d
Tuple!(int, int) divmod(int a, int b)
{
    return tuple(a / b, a % b);
}

auto result = divmod(17, 5);
result[0] // => 3
result[1] // => 2
```

With names, the result explains itself:

```d
Tuple!(int, "quotient", int, "remainder") divmod(int a, int b)
{
    return typeof(return)(a / b, a % b);
}

divmod(17, 5).quotient // => 3
```

`typeof(return)` is the function's return type, which saves writing it again.

## Passing the elements on

`.expand` turns a tuple into a list of separate values, which is what a call needs as arguments:

```d
void show(int a, int b)
{
    writeln(a, ",", b);
}

show(divmod(17, 5).expand); // prints 3,2
```

To get the elements into separate variables, read them one at a time, as in `auto q = result[0];`: D has no declaration that unpacks a tuple in one step.

## Tuples or structs

A tuple is quick and light.
When it is used in many places, or has many elements, a struct with named fields is clearer, and can have member functions.
You cannot add member functions of your own to a tuple.

[concept-functions]: https://exercism.org/tracks/d/concepts/functions
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
[concept-templates]: https://exercism.org/tracks/d/concepts/templates
[ref-phobos-tuple]: https://dlang.org/phobos/std_typecons.html#Tuple
