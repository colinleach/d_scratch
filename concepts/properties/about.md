# About

A *property* is a member function that is used like a field: without parentheses to read it, and with `=` to set it.
It lets a class keep its data private, and still offer a simple way to use it.

```d
class Car
{
    private int _speed;

    int speed() const
    {
        return _speed;
    }

    void speed(int value)
    {
        if (value >= 0)
        {
            _speed = value;
        }
    }
}
```

```d
auto car = new Car;

car.speed = 10;  // calls speed(10)
car.speed        // => 10, calls speed()
```

Two functions share the name `speed`, as in [overloading][concept-overloading]:

- the *getter* has no parameters and returns the value, and is used when `car.speed` is read;
- the *setter* has one parameter, and is used when `car.speed = x` is written.

`const` after the parameters of the getter promises that it does not change the object; the [Immutability concept][concept-immutability] covers it.
By convention, the private field has the same name with an underscore in front, `_speed`.
The [Classes concept][concept-classes] covers `private`.

## Validating

The setter is a function, so it can check the value before keeping it:

```d
car.speed = -5; // ignored by the setter above
car.speed       // => 10
```

A setter can ignore a bad value, as above, or throw an exception, from the [Exceptions concept][concept-exceptions].
Public fields cannot do this: any value can be written to them.

## Read-only properties

A property with a getter and no setter is read-only:

```d
class Circle
{
    private double _radius;

    this(double radius)
    {
        _radius = radius;
    }

    double radius() const
    {
        return _radius;
    }

    double area() const
    {
        return 3.14159 * _radius * _radius;
    }
}
```

Assigning to it does not compile:

```d
circle.area = 5.0; // Error: function `geometry.Circle.area() const` is not callable using argument types `(double)`
```

A property need not be backed by a field: `area` above is worked out each time that it is read.
This is the main advantage of properties: a field can later become a calculation, or get a check, with little change to the code that uses it.
A property is not quite a field, though: `car.speed += 5` does not compile, and has to become `car.speed = car.speed + 5`.

## `@property`

D has an attribute, [`@property`][ref-spec-property], that marks a function as a property:

```d
@property int doubled() const
{
    return 2 * _speed;
}
```

It was once needed to use a function without parentheses.
Now a function that takes no arguments can always be called this way, and a function that takes one can be assigned to, so `@property` makes little difference.
You will see it in older code, and in documentation.
Much of the standard library still uses it, but this syllabus leaves it out.

## Properties of structs

Everything here works for structs too.
It is most used in classes, whose private data should not be reached from outside, though in D the same module can reach it anyway.

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
[concept-immutability]: https://exercism.org/tracks/d/concepts/immutability
[concept-overloading]: https://exercism.org/tracks/d/concepts/overloading
[ref-spec-property]: https://dlang.org/spec/function.html#property-functions
