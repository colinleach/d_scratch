module currency_exchange;

double exchangeMoney(double budget, double exchangeRate)
{
    assert(false, "Please implement the exchangeMoney function");
}

double getChange(double budget, double exchangingValue)
{
    assert(false, "Please implement the getChange function");
}

int getValueOfBills(int denomination, int numberOfBills)
{
    assert(false, "Please implement the getValueOfBills function");
}

int getNumberOfBills(double amount, int denomination)
{
    assert(false, "Please implement the getNumberOfBills function");
}

double getLeftoverOfBills(double amount, int denomination)
{
    assert(false, "Please implement the getLeftoverOfBills function");
}

int exchangeableValue(double budget, double exchangeRate, int spread, int denomination)
{
    assert(false, "Please implement the exchangeableValue function");
}

unittest
{
    // Task 1: Estimate the value after exchange
    import std.math : isClose;

    // A rate below 1
    assert(isClose(exchangeMoney(100_000, 0.8), 125_000.0));

    // A rate above 1
    assert(isClose(exchangeMoney(700_000, 10.0), 70_000.0));

    // A result with a fractional part
    assert(isClose(exchangeMoney(127.5, 1.2), 106.25));
}

unittest
{
    // Task 2: Calculate the money left after an exchange
    import std.math : isClose;

    // A small part of a large budget
    assert(isClose(getChange(463_000, 5_000), 458_000.0));

    // A budget with a fractional part
    assert(isClose(getChange(127.5, 120), 7.5));

    // The whole budget is exchanged
    assert(isClose(getChange(1_250, 1_250), 0.0, 0.0, 1e-9));
}

unittest
{
    // Task 3: Calculate the value of the bills

    // Many large bills
    assert(getValueOfBills(10_000, 128) == 1_280_000);

    // Many small bills
    assert(getValueOfBills(5, 128) == 640);

    // No bills
    assert(getValueOfBills(200, 0) == 0);
}

unittest
{
    // Task 4: Calculate the number of bills

    // An exact number of bills
    assert(getNumberOfBills(100, 20) == 5);

    // Part of a bill is left over
    assert(getNumberOfBills(163_270, 50_000) == 3);

    // An amount with a fractional part
    assert(getNumberOfBills(127.5, 5) == 25);

    // Almost enough for one more bill
    assert(getNumberOfBills(59.99, 20) == 2);

    // Not enough for one bill
    assert(getNumberOfBills(9.5, 10) == 0);
}

unittest
{
    // Task 5: Calculate the leftover amount
    import std.math : isClose;

    // Only a fraction is left over
    assert(isClose(getLeftoverOfBills(10.1, 10), 0.1));

    // A large amount
    assert(isClose(getLeftoverOfBills(654_321.0, 5), 1.0));

    // Whole and fractional parts are left over
    assert(isClose(getLeftoverOfBills(127.5, 20), 7.5));

    // Nothing is left over
    assert(isClose(getLeftoverOfBills(100, 20), 0.0, 0.0, 1e-9));
}

unittest
{
    // Task 6: Calculate the value after exchange

    // The arguments are: budget, exchange rate, spread, denomination

    // Large bills
    assert(exchangeableValue(127.25, 1.20, 10, 20) == 80);

    // Small bills, with the same money
    assert(exchangeableValue(127.25, 1.20, 10, 5) == 95);

    // No spread
    assert(exchangeableValue(100.5, 1.0, 0, 5) == 100);

    // A spread of 25 percent
    assert(exchangeableValue(1_500, 0.84, 25, 40) == 1_400);

    // A rate well below 1
    assert(exchangeableValue(425.33, 0.0009, 30, 700) == 363_300);

    // Not enough for one bill
    assert(exchangeableValue(470_000, 1_050, 30, 1_000) == 0);
}
