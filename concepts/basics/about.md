# About

[D][wiki-d] was designed by [Walter Bright][wiki-bright], with first releases in 2001.
It is a compiled, statically typed language, with a syntax that will look familiar if you know C, C++, Java or C#.
It adds a garbage collector, built-in arrays and strings, and powerful tools for generic and compile-time programming.

This track uses the DMD compiler, version 2.113, with the D runtime and the standard library, [Phobos][ref-phobos-index].

In this syllabus, `// =>` in a code example shows the value of an expression.

## Modules

D code lives in *modules*.
A module is one source file, and its [module declaration][ref-spec-module-declaration] gives its name, which by convention matches the file name:

```d
module geometry;

int perimeter(int length)
{
    return 4 * length;
}
```

This is `source/geometry.d`.
Statements and declarations end with a semicolon, and blocks of code go between braces.

A module makes the code of other modules available with `import`:

```d
import std.stdio;
```

[`std.stdio`][ref-phobos-std-stdio] is a Phobos module, with the function `writeln`, which prints its arguments and then starts a new line.
The tests on this track never ask you to print anything, but `writeln` is useful for finding out what your code is doing.

A program, as opposed to a library, has a function named `main`, where execution starts:

```d
import std.stdio;
import geometry;

void main()
{
    writeln(perimeter(3)); // prints 12
}
```

`void` is the return type of a function that gives no result.
On this track, your solution is a module without `main`: the tests call its functions.

## Functions

A [function][ref-spec-function] takes some parameters and returns a result:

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

- The return type comes first, then the function's name, then the parameters in parentheses, each with its type before its name.
  Parameters are separated by commas.
- The function's statements go between braces.
- `return` ends the function, and gives its result, which must have the function's return type.
- `outerLength` is a *local variable*, which exists only while the function runs.

A function with no parameters is declared with empty parentheses, as in `int defaultLength()`.
Call it as `defaultLength()`.

Each parameter is a copy of the argument, so a function may assign a new value to a parameter without affecting the caller.
It is usually clearer to declare a variable instead.

The compiler checks every call: a call with the wrong number of arguments, or with an argument that cannot be converted to the parameter's type, is a compile error.
So is a function with a return type whose body can finish without a `return`.

### Order of declarations

At the top level of a module, the order of functions does not matter: a function can call one that is declared further down the file.
Inside a function, a variable has to be declared before the statements that use it.

## Variables

D is statically typed: each variable has a fixed type, which it keeps.
A variable is declared with its type, usually with a value:

```d
int width = 10;
```

A new value can be assigned later, with `=`:

```d
width = width + 1;
```

A variable declared with no value starts with its type's *initial value*, which is 0 for an `int`:

```d
int height;
height // => 0
```

[Other types][ref-spec-property-init] start with other values, such as those in the [Numbers concept][concept-numbers].

The keyword `auto` lets the compiler work out the type from the value:

```d
auto depth = 3 * width; // an int
```

`auto` does not make the variable dynamic: `depth` is an `int` for as long as it lives.

A name can be declared only once in a function: a second `int width;` is a compile error.

## Constants

D has several ways to name a value that never changes.
Two are common:

```d
enum sides = 4;
immutable int corners = 2 * sides;
```

- `enum` with a name and a value is a *manifest constant*: the compiler works out the value, and the name stands for it wherever it is used.
  An `enum` has more uses, which the [Enums concept][concept-enums] covers.
- `immutable` is a [type qualifier][ref-spec-immutable]: it makes a variable that cannot be changed after it is given its value.
  The [Immutability concept][concept-immutability] covers it, and the related `const`, in full.

Trying to assign to either is a compile error:

```text
Error: cannot modify constant `sides`
```

Either can be declared at the top level of a module, or inside a function.

## Integers

`int` is the type of whole numbers, such as `42` and `-7`.
It has 32 bits, so it holds values from -2147483648 to 2147483647.
D has other integer types, larger and smaller, which the [Integer Types concept][concept-integer-types] covers.

D never checks the arithmetic on integers: when a result is too big for the type, it silently wraps round.

```d
int.max     // => 2147483647
int.max + 1 // => -2147483648
```

### Arithmetic

| Operator | Meaning        | Example | Result |
| -------- | -------------- | ------- | ------ |
| `+`      | addition       | `2 + 3` | 5      |
| `-`      | subtraction    | `2 - 3` | -1     |
| `*`      | multiplication | `2 * 3` | 6      |

Multiplication comes before addition and subtraction, and parentheses change the order:

```d
2 + 3 * 4   // => 14
(2 + 3) * 4 // => 20
```

Division has some surprises, and the [Numbers concept][concept-numbers] covers it.

## Comments

D has three kinds of [comment][ref-spec-comment]:

```d
// runs to the end of the line
/* can run over
   several lines */
/+ can also run over
   several lines, and /+ can nest +/ inside another +/
```

A `/* */` comment ends at the first `*/`, so it cannot hold another one.
A `/+ +/` comment can, which makes it handy for commenting out code that already has comments.

## Names

A name, whether of a function, a variable, a constant or anything else, starts with a letter or an underscore, followed by letters, digits and underscores.
D is case-sensitive: `perimeter` and `Perimeter` are different names.
Keywords, such as `int`, `return`, `enum`, `auto` and `module`, cannot be used as names.

The [D style guide][ref-dlang-style] recommends:

- camelCase, with the first word in lower case and each word after it starting with a capital letter, for functions, variables and constants, as in `frameLength` and `outerLength`;
- PascalCase, with each word starting with a capital letter, for types, as in `Date`.

The compiler does not enforce either.

## Layout

The compiler ignores line breaks and indentation.
This track follows the usual D style: four spaces for each level of indentation, and each opening brace on a line of its own.

## Compiler messages

The compiler reports *errors*, which stop the compile, and *warnings*, which would not.
On this track, every warning is also an error, so a file that compiles has none.
Fix the first error first, since it may be the cause of the others.
No tests run until the whole file compiles.

## Unit tests

D has tests built into the language.
A [`unittest` block][ref-spec-unittest] is code that runs only when the program is built to test, and an `assert` in it stops the tests with an error when its condition is false:

```d
unittest
{
    assert(perimeter(3) == 12);
}
```

On this track, the tests are at the end of your solution's file, after your code.
You do not need to change them, but you can read them to see what the functions are expected to do.
The tests stop at the first one that fails, and the message gives its line number.

`==` tests whether two values are equal, and is a different operator from `=`, which assigns.

## Placeholders in the exercises

The exercise stubs give each function a placeholder for its body:

```d
int perimeter(int length)
{
    assert(false, "Please implement the perimeter function");
}
```

`assert(false, ...)` always fails, and its text is the message that you see when a test calls the function.
It also tells the compiler that the function never gets as far as returning a value, so the stub compiles, even without a `return`.
Replace the whole line with your own code.

[concept-enums]: https://exercism.org/tracks/d/concepts/enums
[concept-immutability]: https://exercism.org/tracks/d/concepts/immutability
[concept-integer-types]: https://exercism.org/tracks/d/concepts/integer-types
[concept-numbers]: https://exercism.org/tracks/d/concepts/numbers
[ref-dlang-style]: https://dlang.org/dstyle.html
[ref-phobos-index]: https://dlang.org/phobos/index.html
[ref-phobos-std-stdio]: https://dlang.org/phobos/std_stdio.html
[ref-spec-comment]: https://dlang.org/spec/lex.html#comment
[ref-spec-function]: https://dlang.org/spec/function.html#function-declarations
[ref-spec-immutable]: https://dlang.org/spec/const3.html#immutable_storage_class
[ref-spec-module-declaration]: https://dlang.org/spec/module.html#module_declaration
[ref-spec-property-init]: https://dlang.org/spec/property.html#init
[ref-spec-unittest]: https://dlang.org/spec/unittest.html
[wiki-bright]: https://en.wikipedia.org/wiki/Walter_Bright
[wiki-d]: https://en.wikipedia.org/wiki/D_(programming_language)
