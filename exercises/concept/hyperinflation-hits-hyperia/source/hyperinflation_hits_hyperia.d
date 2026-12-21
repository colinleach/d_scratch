module hyperinflation_hits_hyperia;

long denomination(long base, long multiplier)
{
    assert(false, "Please implement the denomination function");
}

bool fitsInInt(long amount)
{
    assert(false, "Please implement the fitsInInt function");
}

long payroll(int salary, int employees)
{
    assert(false, "Please implement the payroll function");
}

ubyte nextSerialNumber(ubyte serialNumber)
{
    assert(false, "Please implement the nextSerialNumber function");
}

bool canAfford(uint savings, int price)
{
    assert(false, "Please implement the canAfford function");
}

unittest
{
    // Task 1: Work out a denomination

    // A bank note
    assert(denomination(10_000, 1_000) == 10_000_000);

    // Too big for an int, but not for a long
    assert(denomination(1_000_000, 1_000_000) == 1_000_000_000_000);

    // Too big for a long
    assert(denomination(long.max / 2, 10_000) == -1);

    // Too big, but wrapping to a positive number
    assert(denomination(5_000_000_000, 5_000_000_000) == -1);

    // The largest long
    assert(denomination(long.max, 1) == long.max);
}

unittest
{
    // Task 2: Check whether an amount fits in an int

    // A small amount
    assert(fitsInInt(1_000));

    // The largest int
    assert(fitsInInt(2_147_483_647));

    // One more than that
    assert(!fitsInInt(2_147_483_648));

    // The smallest int
    assert(fitsInInt(-2_147_483_648));

    // One less than that
    assert(!fitsInInt(-2_147_483_649));
}

unittest
{
    // Task 3: Work out the payroll

    // A small bank
    assert(payroll(2_000, 30) == 60_000);

    // More than an int can hold
    assert(payroll(2_000_000_000, 3) == 6_000_000_000);

    // Two large numbers
    assert(payroll(100_000, 100_000) == 10_000_000_000);

    // Nobody to pay
    assert(payroll(2_000_000_000, 0) == 0);
}

unittest
{
    // Task 4: Number the next bank note

    // An ordinary number
    assert(nextSerialNumber(7) == 8);

    // The last but one
    assert(nextSerialNumber(254) == 255);

    // After the last number comes zero
    assert(nextSerialNumber(255) == 0);
}

unittest
{
    // Task 5: Check whether someone can afford something

    // More than enough
    assert(canAfford(100, 60));

    // Exactly enough
    assert(canAfford(100, 100));

    // Not enough
    assert(!canAfford(100, 101));

    // A negative price is a refund
    assert(canAfford(100, -5));

    // A refund with no savings
    assert(canAfford(0, -1));

    // Savings too large for an int
    assert(canAfford(4_000_000_000, 2_000_000_000));
}
