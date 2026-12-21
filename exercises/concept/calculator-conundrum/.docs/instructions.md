# Instructions

You are building the error handling for a simple calculator of whole numbers.

## 1. Calculate

Complete the `calculate` function, which takes two `int` values, `first` and `second`, and a `string`, `operation`.
It returns, as a `string`, the whole calculation, such as `"16 + 51 = 67"`.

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
If the check is missing, the tests end with only a line such as `Program exited with code -8`.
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

## 5. Count the failures

The calculator keeps count of the calculations that fail.

Complete the `countedCalculate` function, which takes the same parameters as `calculate`, and then `ref int failures`.
It returns what `calculate` returns.
If `calculate` throws, it adds 1 to `failures`, and the caller still receives the exception.
Use a scope guard for this.

```d
int failures = 0;
countedCalculate(2, 3, "*", failures) // => "2 * 3 = 6"
failures                              // => 0
countedCalculate(2, 0, "/", failures) // throws an Exception
failures                              // => 1
```
