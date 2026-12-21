# Instructions

In this exercise you are going to work with savings accounts.
Each year, the balance of a savings account, which is the amount of money in it, is updated with interest.
The interest rate that the bank gives depends on the balance:

- 3.213% for a negative balance, which makes the balance more negative;
- 0.5% for a balance of 0 or more, and less than 1000 dollars;
- 1.621% for a balance of 1000 dollars or more, and less than 5000 dollars;
- 2.475% for a balance of 5000 dollars or more.

## 1. Calculate the interest rate

Complete the `interestRate` function, which takes one parameter, `balance`, a `double`.
It returns, as a `double`, the interest rate for that balance, as a percentage.

```d
interestRate(200.75) // => 0.5
```

## 2. Calculate the interest

Complete the `interest` function, which takes one parameter, `balance`, a `double`.
It returns, as a `double`, the interest for one year on that balance, at the rate from task 1.

```d
interest(200.75) // => 1.00375
```

## 3. Calculate the annual balance update

Complete the `annualBalanceUpdate` function, which takes one parameter, `balance`, a `double`.
It returns, as a `double`, the balance after one year, with the interest added.

```d
annualBalanceUpdate(200.75) // => 201.75375
```

## 4. Calculate the balance after some years

Complete the `balanceAfterYears` function, which takes two parameters:

- `balance`: the balance at the start, a `double`;
- `years`: the number of years, an `int` of 0 or more.

It returns, as a `double`, the balance after that many years.
The interest is *compound*: each year's interest is added to the balance, so the interest for the next year is worked out on the new balance, at the rate for the new balance.

```d
balanceAfterYears(200.75, 3) // => about 203.776
```

## 5. Calculate the years to reach the desired balance

Complete the `yearsBeforeDesiredBalance` function, which takes two `double` parameters:

- `balance`: the balance at the start, which is greater than 0;
- `targetBalance`: the balance that you want to reach.

It returns, as an `int`, the smallest number of whole years after which the balance is at least `targetBalance`.
If the balance is already at least `targetBalance`, it returns 0.

```d
yearsBeforeDesiredBalance(200.75, 214.88) // => 14
```
