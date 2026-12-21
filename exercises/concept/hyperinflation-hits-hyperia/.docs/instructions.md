# Instructions

Inflation in Hyperia is out of control, and you have been flown in to help the central bank.
The numbers there are so large that they no longer fit where they used to.

## 1. Work out a denomination

The value printed on a bank note is a *base* multiplied by a *multiplier*, which the bank changes often.

Complete the `denomination` function, which takes two positive `long` values, `base` and `multiplier`, and returns a `long`, their product.
If the product is too large for a `long`, it returns -1.

```d
denomination(10_000, 1_000)        // => 10000000
denomination(long.max / 2, 10_000) // => -1
```

## 2. Check whether an amount fits in an int

Some of the bank's old machines only understand `int` values.

Complete the `fitsInInt` function, which takes a `long`, `amount`, and returns a `bool`, `true` if an `int` can hold the amount.

```d
fitsInInt(1_000)         // => true
fitsInInt(3_000_000_000) // => false
```

## 3. Work out the payroll

Your boss wants to be sure that there will be no problems on pay day.

Complete the `payroll` function, which takes a salary, `salary`, and a number of people who receive it, `employees`, both `int` values that are not negative.
It returns a `long`, the total to be paid.

```d
payroll(2_000_000_000, 3) // => 6000000000
```

## 4. Number the next bank note

Each bank note has a serial number, a `ubyte`, so that there are only 256 of them.

Complete the `nextSerialNumber` function, which takes a `ubyte`, `serialNumber`, and returns a `ubyte`, the number after it.
The number after 255 is 0.

```d
nextSerialNumber(7)   // => 8
nextSerialNumber(255) // => 0
```

## 5. Check whether someone can afford something

Complete the `canAfford` function, which takes a `uint`, `savings`, and an `int`, `price`, and returns a `bool`, `true` if the savings are at least the price.
A negative price is a refund, which anyone can afford.

```d
canAfford(100, 60) // => true
canAfford(100, -5) // => true
```
