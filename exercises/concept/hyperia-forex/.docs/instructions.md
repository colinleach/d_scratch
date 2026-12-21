# Instructions

You have been tempted to Hyperia, a country with very high inflation, by a very large daily rate.
The Central Bank now allows US dollars as a second currency, so the accounting system needs amounts of money that know their currency.

The file declares the struct `CurrencyAmount`, with these fields:

- `amount`, a `long`;
- `currency`, a `string`, such as `"HD"` or `"USD"`;
- `memo`, a `string`, a note about what the money is for.

The operator functions are for you to declare as well as to write.
Until you have written each one, the tests stop with a message such as `Please write opCmp`.
Tasks 3 and 4 both use `opBinary`, so in task 4 the message also appears when the function is there, but does not compile.

In tasks 2, 3 and 6, the two amounts are always in the same currency.

## 1. Test amounts for equality

Make `==` compare only the number and the currency of two amounts, and ignore the memo.

```d
CurrencyAmount(5, "HD", "rent") == CurrencyAmount(5, "HD", "food") // => true
CurrencyAmount(5, "HD") == CurrencyAmount(5, "USD")                // => false
```

## 2. Compare amounts

Make `<`, `<=`, `>` and `>=` compare the numbers of two amounts, and ignore the memo.

```d
CurrencyAmount(55, "HD") > CurrencyAmount(50, "HD") // => true
```

## 3. Add and subtract amounts

Make `+` and `-` work on two amounts.
The result is a new `CurrencyAmount` in the same currency, and the two amounts do not change.
The memo of the result does not matter.

```d
CurrencyAmount(55, "HD") + CurrencyAmount(100, "HD") // => CurrencyAmount(155, "HD")
CurrencyAmount(55, "HD") - CurrencyAmount(100, "HD") // => CurrencyAmount(-45, "HD")
```

## 4. Multiply an amount

Make `*` multiply an amount by a whole number, a `long`, written after the amount.

```d
CurrencyAmount(10, "HD") * 3 // => CurrencyAmount(30, "HD")
```

## 5. Negate an amount

Make `-`, written before an amount, give the amount with the opposite sign, to stand for a debt.

```d
-CurrencyAmount(10, "HD") // => CurrencyAmount(-10, "HD")
```

## 6. Change an amount

Make `+=` and `-=` change the amount on the left, keeping its currency and memo.

```d
CurrencyAmount total = CurrencyAmount(100, "HD", "savings");
total += CurrencyAmount(40, "HD");
total.amount // => 140
```
