module hyperia_forex;

struct CurrencyAmount
{
    long amount;
    string currency;
    string memo;

    // Add the operator functions here
}

unittest
{
    // Task 1: Test amounts for equality

    assert(__traits(hasMember, CurrencyAmount, "opEquals"), "Please write opEquals");

    CurrencyAmount rent = CurrencyAmount(500, "HD", "rent");
    CurrencyAmount food = CurrencyAmount(500, "HD", "food");

    // The memo does not matter
    assert(rent == food);

    CurrencyAmount more = CurrencyAmount(501, "HD", "rent");

    // Different numbers
    assert(rent != more);

    // Different currencies
    assert(rent != CurrencyAmount(500, "USD", "rent"));
}

unittest
{
    // Task 2: Compare amounts

    static if (__traits(compiles, {
        CurrencyAmount x, y;
        bool r = x < y;
    }))
    {
        CurrencyAmount small = CurrencyAmount(50, "HD", "zoo");
        CurrencyAmount large = CurrencyAmount(500, "HD", "ant");

        // A smaller amount
        assert(small < large);

        // A larger amount
        assert(large > small);

        // Not the other way round
        assert(!(large < small));

        CurrencyAmount same = CurrencyAmount(50, "HD", "ant");

        // Equal amounts, whatever the memo
        assert(small <= same && small >= same);

        // Neither is larger
        assert(!(small > same) && !(small < same));
    }
    else
    {
        assert(false, "Please write opCmp");
    }
}

unittest
{
    // Task 3: Add and subtract amounts

    static if (__traits(compiles, {
        CurrencyAmount x, y;
        x = x + y;
        x = x - y;
    }))
    {
        CurrencyAmount a = CurrencyAmount(100, "HD");
        CurrencyAmount b = CurrencyAmount(55, "HD");

        // Adding
        assert(a + b == CurrencyAmount(155, "HD"));

        // Subtracting
        assert(a - b == CurrencyAmount(45, "HD"));

        // The result may be negative
        assert(b - a == CurrencyAmount(-45, "HD"));

        // The amounts used are not changed
        assert(a.amount == 100 && b.amount == 55);
    }
    else
    {
        assert(false, "Please write opBinary for + and -");
    }
}

unittest
{
    // Task 4: Multiply an amount

    static if (__traits(compiles, {
        CurrencyAmount x, y;
        long n;
        x = x * n;
    }))
    {
        CurrencyAmount a = CurrencyAmount(12, "HD");

        // Twice as much
        assert(a * 2 == CurrencyAmount(24, "HD"));

        // Nothing at all
        assert(a * 0 == CurrencyAmount(0, "HD"));

        long many = 3_000_000_000;

        // A factor too large for an int
        assert((a * many).amount == 36_000_000_000);

        // The amount used is not changed
        assert(a.amount == 12);
    }
    else
    {
        assert(false, "Please write opBinary for * with a long");
    }
}

unittest
{
    // Task 5: Negate an amount

    static if (__traits(compiles, {
        CurrencyAmount x, y;
        x = -x;
    }))
    {
        CurrencyAmount a = CurrencyAmount(12, "HD");

        // A debt
        assert(-a == CurrencyAmount(-12, "HD"));

        // Twice negated
        assert(-(-a) == CurrencyAmount(12, "HD"));

        // The amount used is not changed
        assert(a.amount == 12);
    }
    else
    {
        assert(false, "Please write opUnary for -");
    }
}

unittest
{
    // Task 6: Change an amount

    static if (__traits(compiles, {
        CurrencyAmount x, y;
        x += y;
        x -= y;
    }))
    {
        CurrencyAmount total = CurrencyAmount(100, "HD", "savings");
        CurrencyAmount pay = CurrencyAmount(40, "HD");
        total += pay;

        // Adding to an amount
        assert(total.amount == 140);

        total -= pay;
        total -= pay;

        // Taking away from an amount
        assert(total.amount == 60);

        // The currency and memo stay
        assert(total.currency == "HD" && total.memo == "savings");

        // The other amount is not changed
        assert(pay.amount == 40);
    }
    else
    {
        assert(false, "Please write opOpAssign for += and -=");
    }
}
