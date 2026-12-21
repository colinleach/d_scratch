# Instructions

Your friend Kojo loves numbers, and runs a small website of number games.
Kojo is not much of a programmer, and has asked you for help.

## 1. Add the numbers on the slot machine

One game looks like a slot machine, with two groups of wheels that each show digits.
The digits of a group, read from left to right, make a number.

Complete the `twoSum` function, which takes two arrays, `first` and `second`, each a `const int[]` of digits from 0 to 9.
It returns, as an `int`, the sum of the two numbers.
Each array has at least one digit, and at most eight.

```d
twoSum([1, 2, 3], [0, 7]) // => 130, which is 123 + 7
```

## 2. Recognize a lucky number

This month, the lucky numbers are *palindromes*: numbers that read the same backwards.

Complete the `luckyNumber` function, which takes an `int`, `number`, greater than 0, and returns a `bool`, `true` if the number is a palindrome.

```d
luckyNumber(1441) // => true
luckyNumber(123)  // => false
```

## 3. Check what the user typed

The website has a field where the user types a number.
What the field holds is always a `string`.

Complete the `errorMessage` function, which takes a `string`, `input`, and returns a `string`:

- if the input is empty, `"Required field"`;
- if the input is not a number, or is zero, `"Must be a number besides 0"`;
- otherwise, the input is valid, and the result is `""`.

A number may be negative, and may have a decimal point.

```d
errorMessage("123") // => ""
errorMessage("")    // => "Required field"
errorMessage("abc") // => "Must be a number besides 0"
```

## 4. Pay out whole coins

Winnings can have a fraction of a coin, but only whole coins are paid out.

Complete the `wholeCoins` function, which takes a `double`, `winnings`, 0 or more, and returns an `int`, the winnings with the fraction dropped.

```d
wholeCoins(12.75) // => 12
```

## 5. Announce the winnings

Complete the `winningsMessage` function, which takes a `string`, `input`, the amount won as it was typed, and returns a `string`.

If the input is not valid, as in task 3, it returns the error message.
Otherwise it returns `"You win <coins> coins!"`, with the number of whole coins.
A valid input here is never negative.

```d
winningsMessage("12.75") // => "You win 12 coins!"
winningsMessage("")      // => "Required field"
```
