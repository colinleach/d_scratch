# Introduction

## Properties

A *property* is a member function that is used like a field: without parentheses to read it, and with `=` to set it.
It lets a class keep its data private, and still be simple to use:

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
        _speed = value;
    }
}
```

```d
Car car = new Car;

car.speed = 10; // calls speed(10)
car.speed       // => 10, calls speed()
```

The function with no parameters is the *getter*, and the one with a parameter is the *setter*.
Two functions can have the same name when their parameters differ.
The `const` after the parameters of the getter promises that it does not change the object.
The private field usually has the name of the property, with an underscore in front.

A property is not quite a field: `car.speed += 5` does not compile, so write `car.speed = car.speed + 5`.

### Validating

The setter is a function, so it can check a value before keeping it, and can throw an exception for a bad one, as in the [Exceptions concept][concept-exceptions]:

```d
void speed(int value)
{
    enforce(value >= 0, "speed cannot be negative");
    _speed = value;
}
```

### Read-only properties

A property with a getter and no setter cannot be assigned to.
It need not be backed by a field: it can be worked out each time that it is read.

```d
int doubleSpeed() const
{
    return 2 * _speed;
}
```

[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
