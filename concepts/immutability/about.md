# About

D has two ways to promise that data will not change, and the compiler enforces both.
A promise lets you read code without wondering who might change a value, and lets the compiler reject a mistake.

## `const` and `immutable`

- `immutable` data **never** changes, through any name, for as long as it exists.
- `const` data may not be changed *through this name*, but may be changed through another one, which is not `const`.

```d
immutable int answer = 42;
// answer = 43;   // Error: cannot modify `immutable` expression `answer`

int[] numbers = [1, 2, 3];
const int[] view = numbers;
// view[0] = 9;   // Error: cannot modify `const` expression `view[0]`
numbers[0] = 9;   // fine: view[0] is now 9 as well
```

So `const` says "I will not change it", and `immutable` says "nobody ever will".
`const` is for what a function receives: it accepts both kinds.
`immutable` is for data that must not change at all, such as a table that is made once.

Conversions go one way:

- a mutable value converts to `const` without a cast;
- an `immutable` value converts to `const` without a cast;
- `const` does not convert to mutable or to `immutable`, as that would break the promise.

The last rule is for data that is shared, such as arrays and class objects.
A plain value, such as an `int`, is simply copied, so a `const int` can be assigned to an `int`.

```d
int[] mutable = [1];
const int[] c = mutable;  // fine
int[] back = c;           // Error: cannot implicitly convert expression `c` of type `const(int[])` to `int[]`
```

## Both apply to everything inside

`const` and `immutable` are *transitive*: they apply to everything that the value refers to, not only to the value itself.
A `const` array has `const` elements, and a `const` struct has `const` fields.
There is no way to have a `const` array of elements that can be changed, unlike a `final` array in Java.

To make only the elements `const`, and allow the array to be reassigned, the qualifier goes on the element type, in parentheses:

```d
const(int)[] window = [1, 2, 3];
window = window[1 .. $];  // fine: window itself can change
// window[0] = 5;         // Error: the elements are const
```

## Strings

A `string` is an alias for `immutable(char)[]`: the array can be reassigned, but its characters can never be changed, which is why a string can safely be shared.
`.idup`, from the [Slices concept][concept-slices], makes an `immutable` copy of an array, and `.dup` a mutable one.

```d
string s = "abc";
// char[] c = s;  // Error: cannot implicitly convert expression `s` of type `string` to `char[]`
char[] c = s.dup; // fine
```

## `const` methods

A method that does not change its object is marked `const` after its parameters.
Only such methods can be called on a `const` object:

```d
class Counter
{
    private int count;

    int get() const
    {
        return count;
    }

    void increment()
    {
        count++;
    }
}

void show(const Counter c)
{
    c.get();        // fine
    // c.increment(); // Error: mutable method `Counter.increment` is not callable using a `const` object
}
```

Mark every method that only reads as `const`, so that it can be used on `const` data.
The [Classes concept][concept-classes] describes classes and methods.

## In parameters

A parameter marked `in`, from the [Functions concept][concept-functions], is `const`, with a promise not to keep the value after the function returns, which the compiler checks only with an extra option.
A parameter marked `const` accepts a mutable, a `const` and an `immutable` argument alike, which a parameter of an `immutable` array type does not.

## Constants

[`enum`][concept-enums] values, `immutable` variables and `const` variables all give constants:

```d
enum limit = 100;               // known at compile time, no memory of its own
immutable int[] primes = [2, 3, 5, 7];
```

Use `enum` for a value that is a simple constant that the compiler can work out, and `immutable` for data that is made when the program runs, or has an address that you need.

## Checking that something does not compile

A promise is only a promise if breaking it is an error.
`__traits(compiles, ...)` tells whether code compiles, and `static assert` makes the compiler fail when its condition is false, so a test can check that a change is refused:

```d
static assert(!__traits(compiles, { const int[] z = [1]; z[0] = 2; }));
```

The [Compile-time concept][concept-compile-time] shows how the value of an `enum` is worked out.

[concept-classes]: https://exercism.org/tracks/d/concepts/classes
[concept-compile-time]: https://exercism.org/tracks/d/concepts/compile-time
[concept-enums]: https://exercism.org/tracks/d/concepts/enums
[concept-functions]: https://exercism.org/tracks/d/concepts/functions
[concept-slices]: https://exercism.org/tracks/d/concepts/slices
