# Instructions

You are building the error handling for a simple calculator of whole numbers.

## 1. Calculate

Complete the `calculate` function, which takes two `int` values, `first` and `second`, and a `string`, `operation`.
It returns, as a `string`, the whole sum, such as `"16 + 51 = 67"`.

The operations are `"+"`, `"*"` and `"/"`.

```d
calculate(16, 51, "+") // => "16 + 51 = 67"
calculate(512, 4, "/") // => "512 / 4 = 128"
```

## 2. Refuse other operations

For any other operation, `calculate` throws an `Exception`:

| Operation     | Message                            |
| ------------- | ---------------------------------- |
| `""`          | `"The operation is empty"`         |
| anything else | `"Unknown operation: <operation>"` |

```d
calculate(100, 10, "-") // throws an Exception: "Unknown operation: -"
```

## 3. Refuse to divide by zero

Dividing a whole number by zero crashes a D program, without any exception.
So `calculate` must check first, and throw an `Exception` with the message `"Division by zero is not allowed"`.

```d
calculate(512, 0, "/") // throws an Exception: "Division by zero is not allowed"
```

## 4. Report the problem

Complete the `report` function, which takes the same parameters as `calculate`, and returns a `string`.
It returns what `calculate` returns, or, if `calculate` throws, `"Error: "` followed by the message.
It never throws.

```d
report(1, 0, "/") // => "Error: Division by zero is not allowed"
```

## 5. Count the attempts

The calculator keeps count of how often it is used, whether or not the calculation works.

Complete the `countedCalculate` function, which takes the same parameters as `calculate`, and then `ref int attempts`.
It adds 1 to `attempts`, and returns what `calculate` returns.
An exception from `calculate` is not caught: the caller receives it, and the attempt is still counted.

```d
int attempts = 0;
countedCalculate(2, 3, "*", attempts) // => "2 * 3 = 6"
attempts                              // => 1
```
