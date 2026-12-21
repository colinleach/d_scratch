module cars_assemble;

double successRate(int speed)
{
    assert(false, "Please implement the successRate function");
}

double productionRatePerHour(int speed)
{
    assert(false, "Please implement the productionRatePerHour function");
}

int workingItemsPerMinute(int speed)
{
    assert(false, "Please implement the workingItemsPerMinute function");
}

unittest
{
    // Task 1: Calculate the success rate
    import std.math : isClose;

    // The line is off
    assert(isClose(successRate(0), 0.0, 0.0, 1e-9));

    // The lowest speed
    assert(isClose(successRate(1), 1.0));

    // The highest speed with no faults
    assert(isClose(successRate(4), 1.0));

    // The lowest speed with a 90% success rate
    assert(isClose(successRate(5), 0.9));

    // The highest speed with a 90% success rate
    assert(isClose(successRate(8), 0.9));

    // Speed 9
    assert(isClose(successRate(9), 0.8));

    // The highest speed
    assert(isClose(successRate(10), 0.77));
}

unittest
{
    // Task 2: Calculate the production rate per hour
    import std.math : isClose;

    // The line is off
    assert(isClose(productionRatePerHour(0), 0.0, 0.0, 1e-9));

    // The lowest speed
    assert(isClose(productionRatePerHour(1), 221.0));

    // Speed 4
    assert(isClose(productionRatePerHour(4), 884.0));

    // Speed 6
    assert(isClose(productionRatePerHour(6), 1_193.4));

    // Speed 7
    assert(isClose(productionRatePerHour(7), 1_392.3));

    // Speed 9
    assert(isClose(productionRatePerHour(9), 1_591.2));

    // The highest speed
    assert(isClose(productionRatePerHour(10), 1_701.7));
}

unittest
{
    // Task 3: Calculate the number of working items per minute

    // The line is off
    assert(workingItemsPerMinute(0) == 0);

    // The lowest speed
    assert(workingItemsPerMinute(1) == 3);

    // Speed 5
    assert(workingItemsPerMinute(5) == 16);

    // Speed 6
    assert(workingItemsPerMinute(6) == 19);

    // Speed 8
    assert(workingItemsPerMinute(8) == 26);

    // Speed 9
    assert(workingItemsPerMinute(9) == 26);

    // The highest speed
    assert(workingItemsPerMinute(10) == 28);
}
