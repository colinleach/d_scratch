# About

An [`interface`][ref-spec-interface] describes what a class can do, without saying how.
It has method declarations, with no bodies and no fields:

```d
interface Drivable
{
    void drive();
    int speed() const;
}
```

A class that *implements* an interface lists it after the colon, and must define every one of its methods:

```d
class Car : Drivable
{
    private int _speed = 7;

    void drive()
    {
        _speed += 1;
    }

    int speed() const
    {
        return _speed;
    }
}
```

The names of interfaces are in PascalCase, as for classes.
`const` after a method's parameters promises that the method does not change the object; the [Immutability concept][concept-immutability] covers it.
Unlike a method that overrides one in a base class, a method that implements an interface does not need `override`.

## Using an interface

A variable of an interface type can refer to an object of any class that implements it:

```d
Drivable vehicle = new Car;
vehicle.drive();
vehicle.speed() // => 8
```

Code written for the interface works with any such class, including ones written later.
This is the purpose of interfaces: a function that takes a `Drivable` need not know whether it has a `Car`, a `Truck` or something else.

An interface reference can use only the methods of the interface.
The other members of the class, such as its fields, are hidden.

## Several interfaces

A class can implement any number of interfaces, though it can have only one base class:

```d
interface Named
{
    string name() const;
}

class Car : Drivable, Named
{
    // ... the methods of both, including name()
}
```

When a class has a base class as well, the base class comes first in the list.
An interface can also extend others, with the same colon.

## Testing for an interface

As with a base class, `cast` finds out whether an object implements an interface, and gives `null` if it does not:

```d
Named named = cast(Named) vehicle;
named is null // => false, as a Car implements Named
```

## Ordering objects

Classes can be compared with `<`, `>` and the rest, but have to say how.
Two methods of `Object` can be overridden, and take the other object as an `Object`, which is cast to the class.
`opCmp` serves `<`, `<=`, `>` and `>=`, and `sort`, while `opEquals` serves `==` and `!=`:

```d
class Version
{
    int number;

    this(int number)
    {
        this.number = number;
    }

    override bool opEquals(Object other) const
    {
        auto v = cast(Version) other;
        return number == v.number;
    }

    override int opCmp(Object other) const
    {
        auto v = cast(Version) other;

        if (number < v.number)
        {
            return -1;
        }

        return number > v.number ? 1 : 0;
    }
}
```

`opCmp` returns a negative number, 0 or a positive number, as the [Operator Overloading concept][concept-operator-overloading] describes for structs.
`return number - v.number;` is shorter, but can overflow for large numbers.

## Interface or base class

Use a base class to share code between related classes.
Use an interface to say that unrelated classes can do the same thing.
The two work together: a class may extend one class and implement several interfaces.

[concept-immutability]: https://exercism.org/tracks/d/concepts/immutability
[concept-operator-overloading]: https://exercism.org/tracks/d/concepts/operator-overloading
[ref-spec-interface]: https://dlang.org/spec/interface.html
