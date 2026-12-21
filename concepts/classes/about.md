# About

A [`class`][ref-spec-class] is a type of object, with data and functions of its own, as a [struct][concept-structs] is.
The difference that matters most is that a class is a *reference type*.

```d
class Car
{
    int speed;
    string name;

    this(string name, int speed)
    {
        this.name = name;
        this.speed = speed;
    }

    void accelerate(int amount)
    {
        speed += amount;
    }
}
```

By convention, the name of a class is in PascalCase.
It has *fields*, `speed` and `name`, which hold data, and *methods*, the functions of a class, such as `accelerate`.
`this(...)` is the *constructor*, which sets up a new object, as it does for a struct.

## Objects

An *object*, or instance, is made with `new`, which calls a constructor:

```d
Car car = new Car("Zed", 10);
// or: auto car = new Car("Zed", 10);

car.accelerate(5);
car.speed // => 15
car.name  // => "Zed"
```

The dot reads a field or calls a method.
`this` inside a method is the object that it was called on.

A class with no constructor gets one with no parameters, so `new Car` makes an object with every field at its initial value.
Unlike a struct, a class cannot be given its values by listing them: `Car("Zed", 10)` is not valid.

## References

A variable of a class type does not hold the object: it holds a *reference* to it.
Assigning it copies the reference, not the object, so two variables then refer to the same object:

```d
Car a = new Car("Zed", 10);
Car b = a;

b.speed = 99;
a.speed // => 99, as a and b are the same object
```

A class passed to a function is passed in the same way, so the function can change the caller's object.
This is the opposite of a struct, which is copied.
Use a class when objects have an identity and are shared; use a struct for a simple value.

`==` calls the class's `opEquals`, which is by default true only for the very same object, and `is` tests whether two references are the same object:

```d
Car c = new Car("Zed", 10);
c is a // => false, a different object, even with the same values
c is c // => true
```

## `null`

A class variable that has not been given an object is `null`: it refers to nothing.
Using a `null` reference to read a field or call a method crashes the program, with a segmentation fault on Linux and no message about it:

```d
Car missing;
missing is null // => true
// missing.speed would crash the program
```

Test with `is null` before using a reference that may be empty.
The [Nullable concept][concept-nullable] says more about values that may be missing.

## Hiding data

A member marked `private` can be used only from inside its own module; `public`, the default, can be used anywhere:

```d
class Account
{
    private int balance;

    this(int balance)
    {
        this.balance = balance;
    }

    int getBalance()
    {
        return balance;
    }
}
```

In D, *private* means private to the module, not to the class: any code in the same file, such as the tests that follow your solution, can still read `balance`.
Other modules cannot.
The [Properties concept][concept-properties] shows a tidier way to give access.

## Memory

Objects made with `new` live on the *garbage collector's* heap, and are freed by it when nothing refers to them any longer.
There is nothing to free yourself, and no way to forget to.
The collector decides when to run, which is why objects are best used for values that live for a while, and not for tiny short-lived ones, where a struct is cheaper.

## Printing

`writeln` prints an object as its type name, such as `module.Car`.
The class can define its own text with a method `override string toString() const`, which the [Inheritance concept][concept-inheritance] explains.

A class reference is much like a pointer to the object, and the [Pointers concept][concept-pointers] describes those.

[concept-inheritance]: https://exercism.org/tracks/d/concepts/inheritance
[concept-nullable]: https://exercism.org/tracks/d/concepts/nullable
[concept-pointers]: https://exercism.org/tracks/d/concepts/pointers
[concept-properties]: https://exercism.org/tracks/d/concepts/properties
[concept-structs]: https://exercism.org/tracks/d/concepts/structs
[ref-spec-class]: https://dlang.org/spec/class.html
