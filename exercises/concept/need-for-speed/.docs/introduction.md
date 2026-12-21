# Introduction

## Structs

### Structs

A `struct` is a type that groups values together.
Each value has a name and a type, and is called a *field*:

```d
struct Tank
{
    int capacity;
    int level = 10;
}
```

A field can be given a default value, as `level` is here.
A field without one starts with its type's initial value, which is 0 for an `int`.

A *struct literal* makes a value of the type, giving the fields in the order of their declaration.
Fields left out at the end get their defaults.
A dot reads or changes a field:

```d
Tank tank = Tank(50);
tank.capacity // => 50
tank.level    // => 10
tank.level = 20;
```

### Constructors

A *constructor* is a special function, named `this`, which sets up a new value.
Inside it, and inside the other functions of the struct, `this` also means the value itself, so `this.name` is the field, even when a parameter has the same name:

A `string`, used below, is a value that holds text:

```d
struct Player
{
    string name;
    int score;
    int lives = 3;

    this(string name)
    {
        this.name = name;
    }
}
```

```d
Player player = Player("Ada");
player.name  // => "Ada"
player.lives // => 3
```

A struct with a constructor uses it in place of the plain struct literal.

### Member functions

A function declared inside a struct is a *member function*.
It is called on a value of the struct, and can use that value's fields by name:

```d
struct Counter
{
    int count;

    void add()
    {
        count++;
    }
}
```

```d
Counter counter;
counter.add();
counter.count // => 1
```

### Structs are values

Assigning a struct to another variable, or passing it to a function, makes a copy.
Changing the copy does not change the original:

```d
Counter other = counter;
other.add();
counter.count // => 1
```

To let a function change the caller's struct, declare the parameter `ref`.
