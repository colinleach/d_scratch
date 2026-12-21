# Introduction

## Classes

A `class` is a type of object, with fields and member functions, called *methods*, as a [struct][concept-structs] is.
It can have a constructor, named `this`:

```d
class Counter
{
    private int total;
    int step;

    this(int step)
    {
        this.step = step;
    }

    void add()
    {
        total += step;
    }

    int getTotal()
    {
        return total;
    }
}
```

An *object* of the class is made with `new`, which calls the constructor:

```d
Counter counter = new Counter(5);
counter.add();
counter.getTotal() // => 5
```

A class with no constructor is made without arguments, as in `new Car`, and its fields start with their initial values.

### Private members

A `private` member is meant for the class's own use.
In D, it can still be used by any code in the same file, but not from other files.

### References

A variable of a class type holds a *reference* to an object, not the object itself.
This is the opposite of a struct, which is copied.
Assigning a class variable, or passing it to a function, copies only the reference, so both refer to the same object:

```d
Counter other = counter;
other.add();
counter.getTotal() // => 10
```

`is` tells whether two references are to the same object.

### `null`

A class variable that has not been given an object is `null`: it refers to nothing.
Using its fields or methods crashes the program, so test with `is null` or `!is null` first where a reference may be empty:

```d
Counter missing;
missing is null  // => true
counter !is null // => true
```

`!=` does not work with `null`: `counter != null` is a compile error.

Objects need not be freed: the *garbage collector* frees those that nothing refers to any longer.

[concept-structs]: https://exercism.org/tracks/d/concepts/structs
