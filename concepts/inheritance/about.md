# About

A class can be built on another, and gets everything that the other has.
The new class is the *subclass*, or derived class, and the one that it extends is the *base class*, or superclass:

```d
class Animal
{
    protected string name;

    this(string name)
    {
        this.name = name;
    }

    string sound()
    {
        return "...";
    }

    string describe()
    {
        return name ~ " says " ~ sound();
    }
}

class Dog : Animal
{
    this(string name)
    {
        super(name);
    }

    override string sound()
    {
        return "woof";
    }

    void fetch()
    {
        // only dogs fetch
    }
}
```

A subclass is declared with a colon and the base class.
It has the fields and methods of the base class, and may add its own, such as `fetch`.
A class can have only one base class.
The [Classes concept][concept-classes] describes classes.

## `super`

`super(...)` in a constructor calls the base class's constructor, which sets up the part of the object that the base class owns.
When the base class has constructors that need arguments, the subclass must call one of them.

In a method, `super.method()` calls the base class's version of an overridden method:

```d
override string describe()
{
    return super.describe() ~ "!";
}
```

## `override`

A method that has the same name and parameters as one in the base class replaces it, but D insists that you say so with `override`.
Without it, the compiler refuses:

```text
Error: cannot implicitly override base class method `pets.A.f` with `pets.B.f`; add `override` attribute
```

This catches a method that replaces another by accident.
The word also catches the opposite mistake: a method marked `override` whose name or parameters are slightly different replaces nothing, and the compiler says that it `does not override any function`.

Every method of a class can be replaced in a subclass, unless it is `final` or `private`.
A call goes to the version for the object's real class, not for the type of the variable:

```d
Animal pet = new Dog("Rex");
pet.describe() // => "Rex says woof"
```

Here `pet` is an `Animal`, but the object is a `Dog`, so `Dog.sound` is called.
This is *polymorphism*.
A reference to a base class can refer to an object of any subclass, without a conversion, but it cannot call `fetch`, which `Animal` does not have.

## Casting down

`cast(Dog)` turns an `Animal` reference back into a `Dog` reference, when the object is a dog.
When it is not, the result is `null`:

```d
Dog dog = cast(Dog) pet;           // the dog
Dog notDog = cast(Dog) new Animal("Cat"); // null
notDog is null // => true
```

Test the result with `is null` before using it.

## Abstract classes

An `abstract` class cannot be created with `new`, but is a base for others.
It may have `abstract` methods, which have no body, and that each non-abstract subclass must define:

```d
abstract class Shape
{
    abstract double area() const;

    string label() const
    {
        return "shape";
    }
}

class Square : Shape
{
    double side;

    this(double side)
    {
        this.side = side;
    }

    override double area() const
    {
        return side * side;
    }
}
```

`const` after a method's parameters promises that the method does not change the object; the [Immutability concept][concept-immutability] covers it.

## `final`

A method marked `final` cannot be overridden, and a `final class` cannot have subclasses.
Use it where replacing the code would break the class.

## `protected`

A `protected` member can be used from the class, its subclasses and any code in the same module.
`private` allows only code in the same module, and `public`, the default, anyone.

## Printing

Every class is made from the base class `Object`, which has a method `toString` that gives the name of the class, which is what `writeln` shows.
A class overrides it to give something better:

```d
override string toString() const
{
    return name;
}
```

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[concept-immutability]: https://exercism.org/tracks/d/concepts/immutability
