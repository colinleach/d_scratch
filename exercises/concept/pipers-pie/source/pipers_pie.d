module pipers_pie;

long factorial(int n)
{
    assert(false, "Please implement the factorial function");
}

long doubleFactorial(int n)
{
    assert(false, "Please implement the doubleFactorial function");
}

double pipersPi(int lastTerm)
{
    assert(false, "Please implement the pipersPi function");
}

unittest
{
    // Task 1: Factorial

    // Zero
    assert(factorial(0) == 1);

    // One
    assert(factorial(1) == 1);

    // A small number
    assert(factorial(4) == 24);

    // Too big for an int
    assert(factorial(15) == 1_307_674_368_000);
}

unittest
{
    // Task 2: Double factorial

    // Zero
    assert(doubleFactorial(0) == 1);

    // One
    assert(doubleFactorial(1) == 1);

    // An odd number
    assert(doubleFactorial(5) == 15);

    // An even number
    assert(doubleFactorial(6) == 48);

    // Too big for an int
    assert(doubleFactorial(21) == 13_749_310_575);
}

unittest
{
    // Task 3: Approximate pi

    import std.math : isClose;

    // The first term only
    assert(isClose(pipersPi(0), 2.0));

    // Two terms
    assert(isClose(pipersPi(1), 8.0 / 3.0));

    // Three terms
    assert(isClose(pipersPi(2), 44.0 / 15.0));

    // Many terms come close to pi
    assert(isClose(pipersPi(15), 3.14159265, 1e-4));
}
