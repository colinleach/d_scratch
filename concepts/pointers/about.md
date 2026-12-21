# About

A *pointer* holds the address in memory of another value.
D has them, as C does, but a D program needs them far less often than a C program, so this is a short reference.

## Making and using a pointer

`int*` is the type "pointer to an `int`".
`&x` is the address of the variable `x`, and `*p` is the value that `p` points to:

```d
int x = 5;
int* p = &x;

*p = 6;
x // => 6, as p points at x
```

Reading and writing through `*p` are the same as reading and writing `x`.
A pointer does not copy what it points to, so several pointers, and the variable itself, can see one value.

## `null`

A pointer that points to nothing is `null`, which is also the value of a pointer that is not given one:

```d
int* nothing;
nothing is null // => true
```

Reading `*nothing` crashes the program, with a segmentation fault on Linux.
Test a pointer that may be `null`, with `is null`, before using it.
The `in` operator of the [Associative Arrays concept][concept-associative-arrays] gives a pointer, which is null when the key is not found.
A declaration can stand in the condition of an `if`, and the block runs only when the pointer is not `null`:

```d
int[string] counts = ["a": 1];

if (int* value = "a" in counts)
{
    *value += 1; // changes the entry in the array
}

counts["a"] // => 2
```

## Pointers to structs

When a pointer points to a struct, `.` reaches its fields through the pointer, with no need to write `(*p).field`:

```d
struct Car
{
    int speed;
}

Car car = Car(1);
Car* p = &car;

p.speed = 9;
car.speed // => 9
```

`new` with a number type or a struct makes a value on the garbage collector's memory, and gives a pointer to it:

```d
int* number = new int;
*number = 3;

Car* fresh = new Car(4);
fresh.speed // => 4
```

Nothing has to be freed: the garbage collector does it when no pointer refers to the value any longer.
The [Structs concept][concept-structs] describes structs.

## Why D needs them rarely

Other tools do what pointers do in C:

- to let a function change its caller's variable, use `ref`, from the [Functions concept][concept-functions];
- to refer to a part of an array, or to the whole of one, use a slice, from the [Slices concept][concept-slices];
- to share an object, use a class, from the [Classes concept][concept-classes];
- to say that a value may be missing, use [`Nullable`][concept-nullable].

`ref`, slices and `Nullable` are checked by the compiler, or at run time, where pointers are not.
A class reference can still be `null`, and using it then crashes in the same way.

## Arithmetic

A pointer to an element of an array can be moved to the next one, with `p + 1`, which is how C walks along arrays.
D allows it, but `ref`, slices and `foreach` do the same job with bounds checks, and a pointer that is moved off the end of an array reads whatever lies there, without any error.
Avoid it.

[concept-associative-arrays]: https://exercism.org/tracks/d/concepts/associative-arrays
[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[concept-functions]: https://exercism.org/tracks/d/concepts/functions
[concept-nullable]: https://exercism.org/tracks/d/concepts/nullable
[concept-slices]: https://exercism.org/tracks/d/concepts/slices
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
