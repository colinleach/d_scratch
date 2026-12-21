# Introduction

## Default Parameters

A parameter can be given a *default value*, which the function uses when a call leaves out that argument.
The default is written in the function's declaration, after the name of the parameter, with `=`:

```d
int ticketPrice(int visitors, int pricePerVisitor = 12)
{
    return visitors * pricePerVisitor;
}
```

```d
ticketPrice(3, 10) // => 30
ticketPrice(3)     // => 36, as pricePerVisitor is 12
```

A default can be a value of any type, such as a number or a string.

### Several defaults

A function can have several parameters with defaults:

```d
int area(int width = 2, int height = 3)
{
    return width * height;
}
```

```d
area(5, 4) // => 20
area(5)    // => 15
area()     // => 6
```

A call leaves out arguments from the end of the list: the first argument of a call goes to the first parameter, and so on.
For this reason, parameters with defaults are usually the last ones, after the parameters that every call has to give.

A call can also name an argument, which lets it give a later parameter and leave out an earlier one:

```d
area(height: 10) // => 20
```

Leaving out an argument for a parameter that has no default is a compile error.
