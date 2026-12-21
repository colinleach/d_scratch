# Introduction

## Inheritance

A [class][concept-classes] can be built on another one.
The new class, the *subclass*, has all the fields and methods of the *base class*, and can add its own.
It is written with a colon:

```d
class Animal
{
    protected string name;

    this(string name)
    {
        this.name = name;
    }

    string speak()
    {
        return "...";
    }
}

class Dog : Animal
{
    this(string name)
    {
        super(name);
    }

    override string speak()
    {
        return name ~ " says woof";
    }
}
```

A `protected` member can be used by the class and its subclasses, and, like a `private` one, by any code in the same file.

Constructors are not inherited.
When the constructor of the base class needs arguments, a subclass writes its own, and calls the base one with `super(...)`.

### Overriding

A subclass can replace a method of its base class, and must say `override`.
`super.speak()` calls the version of the base class.

A variable of the base type can refer to an object of any subclass, and calling a method runs the version of the object's own class:

```d
Animal pet = new Dog("Rex");
pet.speak() // => "Rex says woof"
```

### Abstract classes

An `abstract` method has no body, and every subclass that is to be made with `new` has to write it.
A class with an abstract method is abstract itself: `new` cannot make one.

```d
abstract class Shape
{
    abstract double area();
}
```

### Casting down

`cast` turns a reference of the base type into one of a subclass.
It gives `null` if the object is not of that class, so it is also the way to ask what an object is.
An `if` can declare a variable for the result, and its condition is true when the reference is not `null`:

```d
if (auto dog = cast(Dog) pet)
{
    // pet is a Dog, and dog refers to it
}
```

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
