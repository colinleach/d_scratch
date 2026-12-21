# Introduction

## Basics

D is a compiled, statically typed language, with a syntax that will look familiar if you know C, C++, Java, C# or JavaScript.

### Modules and functions

D code lives in *modules*.
A module is one source file, and it normally starts with a `module` line, which gives its name:

```d
module geometry;

int perimeter(int length)
{
    return 4 * length;
}
```

`perimeter` is a *function*:

- The return type comes first, then the function's name, then the parameters in parentheses, each with its type before its name.
  Parameters are separated by commas.
- The function's statements go between braces, and each statement ends with a semicolon.
- `return` ends the function, and gives its result.

`int` is the type of whole numbers, such as `42` and `-7`.

In this syllabus, `// =>` in a code example shows the value of an expression.

To call a function, write its name with the arguments in parentheses:

```d
perimeter(3) // => 12
```

A function with no parameters is declared, and called, with empty parentheses.

A function can call another function in the same module, whether that function is declared above or below it:

```d
int frameLength(int length, int gap)
{
    int outerLength = length + 2 * gap;
    return perimeter(outerLength);
}
```

```d
frameLength(3, 1) // => 20
```

### Variables and constants

`outerLength`, above, is a *local variable*.
A variable is declared with its type, or with `auto`, which lets the compiler work out the type from the value:

```d
int width = 10;
auto depth = 3 * width; // an int

width = width + 1;
```

A variable keeps its type for as long as it lives.

A value that never changes can be given a name with `enum` or `immutable`:

```d
enum sides = 4;
immutable int corners = sides;
```

Either can be declared inside a function, or outside all functions, where every function in the module can use it.
Trying to assign a new value to one is a compile error.

### Arithmetic

`+`, `-` and `*` add, subtract and multiply.
Multiplication comes first, and parentheses change the order:

```d
2 + 3 * 4   // => 14
(2 + 3) * 4 // => 20
```

### Comments

```d
// runs to the end of the line
/* can run over
   several lines */
/+ can also run over several lines, and /+ can nest +/ +/
```

### Names

D is case-sensitive: `perimeter` and `Perimeter` are different names.
By convention, functions, variables and constants are named in camelCase, as in `frameLength`.

### The exercise file

The file for your solution has your code at the top, and the tests below it, in blocks that start with `unittest`.
You do not need to change the tests, but you can read them to see what each function is expected to do.
A test such as `assert(perimeter(3) == 12);` checks that `perimeter(3)` gives 12.
`==` tests whether two values are equal, while `=` assigns a value.
The tests stop at the first failure.
The message gives the line number of the `assert` that failed, such as 12 in `source/geometry.d(12): unittest failure`, and the comment above that line says what it checks.
No test runs until the whole file compiles, so fix any compiler errors first, starting with the first one.

To start with, the body of each function is a placeholder:

```d
int perimeter(int length)
{
    assert(false, "Please implement the perimeter function");
}
```

It always fails, with the message in quotes, when a test calls the function.
Replace the whole line with your own code.
