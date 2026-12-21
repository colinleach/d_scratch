# About

A [`struct`][ref-spec-struct] groups several values, its *fields*, into one type of your own:

```d
struct Car
{
    int speed;
    int battery = 100;
}
```

Each field has a type and a name, as a variable does, and may have a default value, such as 100 above.
By convention, a struct's name is in PascalCase.

## Creating a struct

A struct variable that is not given a value starts with every field at its default, or at its type's initial value if it has none:

```d
Car a;           // => Car(0, 100)
```

Calling the type's name, with values for the fields in the order that they are declared, makes a *struct literal*.
Fields that are left out get their defaults:

```d
Car b = Car(5, 50); // speed 5, battery 50
Car c = Car(5);     // speed 5, battery 100
auto d = Car(7);    // the type is Car
```

A field is read and written with a dot:

```d
c.speed       // => 5
c.battery = 80;
```

`writeln` prints a struct, with its type and its fields, as in `Car(5, 80)`.

## Member functions

A struct can have functions of its own, called *member functions* or methods, which are declared inside it and called with the dot:

```d
struct Car
{
    int speed;
    int battery = 100;

    bool canDrive()
    {
        return battery > 0;
    }

    void drive()
    {
        battery -= speed; // a faster car uses more battery
    }
}
```

```d
Car car = Car(20);
car.drive();
car.battery   // => 80
car.canDrive() // => true
```

Inside a member function, the fields are used by name, and refer to the struct that the function was called on.
`this` is that struct, when you need to name it:

```d
void reset()
{
    this.battery = 100;
}
```

## Constructors

A *constructor* is a member function named `this`, with no return type, which sets up a new struct.
Calling the type's name with arguments calls it:

```d
struct Car
{
    int speed;
    int battery;

    this(int speed)
    {
        this.speed = speed;
        this.battery = 100;
    }
}
```

```d
Car car = Car(20); // calls the constructor
```

Here `this.speed` is the field, and `speed` alone is the parameter, which hides it: this is why `this` is needed.
Once a struct has a constructor, a struct literal that lists the fields no longer works, and the arguments must fit the constructor.

A struct cannot have a constructor with no parameters: `Car()` always gives the default values of the fields.
That is why fields have defaults.

## Structs are values

A struct is a *value type*: assigning it, passing it to a function, or returning it gives the other side its own copy, which changes independently of the original.

```d
Car a = Car(10);
Car b = a;
b.speed = 99;
a.speed // => 10, as b is a copy
```

This differs from a class, which the [Classes concept][concept-classes] describes, and from a dynamic array, which shares its elements.
It applies to a function's parameter as well:

```d
void speedUp(Car c)
{
    c.speed += 1; // changes only the copy
}
```

To change the caller's struct, use `ref`, from the [Functions concept][concept-functions]:

```d
void speedUp(ref Car c)
{
    c.speed += 1;
}
```

Or return the new struct, and assign it.

Two structs of one type can be compared with `==`, which is true when every field is equal.

A [pointer][concept-pointers] can also refer to a struct, though a `ref` parameter is usually enough.

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[concept-functions]: https://exercism.org/tracks/d/concepts/functions
[concept-pointers]: https://exercism.org/tracks/d/concepts/pointers
[ref-spec-struct]: https://dlang.org/spec/struct.html
