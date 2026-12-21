module interest_is_interesting;

double interestRate(double balance)
{
    assert(false, "Please implement the interestRate function");
}

double interest(double balance)
{
    assert(false, "Please implement the interest function");
}

double annualBalanceUpdate(double balance)
{
    assert(false, "Please implement the annualBalanceUpdate function");
}

double balanceAfterYears(double balance, int years)
{
    assert(false, "Please implement the balanceAfterYears function");
}

int yearsBeforeDesiredBalance(double balance, double targetBalance)
{
    assert(false, "Please implement the yearsBeforeDesiredBalance function");
}

unittest
{
    // Task 1: Calculate the interest rate
    import std.math : isClose;

    // A negative balance
    assert(isClose(interestRate(-0.01), 3.213));

    // A balance of zero
    assert(isClose(interestRate(0), 0.5));

    // Just under 1000
    assert(isClose(interestRate(999.99), 0.5));

    // Exactly 1000
    assert(isClose(interestRate(1_000), 1.621));

    // Just under 5000
    assert(isClose(interestRate(4_999.99), 1.621));

    // Exactly 5000
    assert(isClose(interestRate(5_000), 2.475));

    // A large balance
    assert(isClose(interestRate(5_639_998.74), 2.475));
}

unittest
{
    // Task 2: Calculate the interest
    import std.math : isClose;

    // A negative balance
    assert(isClose(interest(-10_000), -321.3));

    // A small balance
    assert(isClose(interest(200.75), 1.00375));

    // A medium balance
    assert(isClose(interest(4_999.99), 81.0498379));

    // A large balance
    assert(isClose(interest(34_600.80), 856.3698));
}

unittest
{
    // Task 3: Calculate the annual balance update
    import std.math : isClose;

    // An empty account
    assert(isClose(annualBalanceUpdate(0), 0.0, 0.0, 1e-9));

    // A small balance
    assert(isClose(annualBalanceUpdate(200.75), 201.75375));

    // A balance of 1000
    assert(isClose(annualBalanceUpdate(1_000), 1_016.21));

    // A negative balance
    assert(isClose(annualBalanceUpdate(-152_964.231), -157_878.97174203));
}

unittest
{
    // Task 4: Calculate the balance after some years
    import std.math : isClose;

    // No years
    assert(isClose(balanceAfterYears(200.75, 0), 200.75));

    // One year
    assert(isClose(balanceAfterYears(200.75, 1), 201.75375));

    // Several years
    assert(isClose(balanceAfterYears(200.75, 3), 203.77633134375));

    // The rate goes up after the first year
    assert(isClose(balanceAfterYears(998, 2), 1_019.2484679));

    // A debt grows
    assert(isClose(balanceAfterYears(-100, 2), -106.52923369));
}

unittest
{
    // Task 5: Calculate the years to reach the desired balance

    // The balance is already the target
    assert(yearsBeforeDesiredBalance(1_000, 1_000) == 0);

    // The balance is above the target
    assert(yearsBeforeDesiredBalance(1_200, 1_000) == 0);

    // A small balance
    assert(yearsBeforeDesiredBalance(200.75, 214.88) == 14);

    // The rate stays the same
    assert(yearsBeforeDesiredBalance(100, 125.80) == 47);

    // A medium balance
    assert(yearsBeforeDesiredBalance(1_000, 1_100) == 6);

    // The rate goes up on the way
    assert(yearsBeforeDesiredBalance(2_345.67, 12_345.6789) == 85);
}
