# Introduction

## Interfaces

### Interfaces

An `interface` says what a class can do, without saying how.
It has method declarations, with no bodies and no fields:

```d
interface Drivable
{
    void drive();
    int distance();
}
```

A class that *implements* an interface names it after a colon, and has to define all of its methods:

```d
class Car : Drivable
{
    private int total;

    void drive()
    {
        total += 7;
    }

    int distance()
    {
        return total;
    }
}
```

A variable of the interface type can refer to an object of any class that implements it, and only the methods of the interface can be used through it:

```d
Drivable vehicle = new Car;
vehicle.drive();
vehicle.distance() // => 7
```

A class can implement several interfaces, written with commas between them.
`cast` asks whether an object implements an interface, and gives `null` if it does not:

```d
Drivable other = cast(Drivable) new Object;
other is null // => true
```

`Object` is the class that every class is built on.

### Ordering objects

To compare objects with `<` and `>`, and to sort them, a class overrides the method `opCmp` of `Object`.
It takes the other object as an `Object`, which is cast to the class.
It returns a negative number, 0 or a positive number, when this object is smaller than, equal to or larger than the other:

```d
class Score
{
    int points;

    override int opCmp(Object other)
    {
        Score score = cast(Score) other;
        return points - score.points;
    }
}
```
