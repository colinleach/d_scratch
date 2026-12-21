module calculator_conundrum;

string calculate(int first, int second, string operation)
{
    assert(false, "Please implement the calculate function");
}

string report(int first, int second, string operation)
{
    assert(false, "Please implement the report function");
}

string countedCalculate(int first, int second, string operation, ref int failures)
{
    assert(false, "Please implement the countedCalculate function");
}

unittest
{
    // Task 1: Calculate

    // Addition
    assert(calculate(16, 51, "+") == "16 + 51 = 67");

    // Multiplication
    assert(calculate(32, 6, "*") == "32 * 6 = 192");

    // Division
    assert(calculate(512, 4, "/") == "512 / 4 = 128");

    // Division drops the fraction
    assert(calculate(7, 2, "/") == "7 / 2 = 3");

    // A negative number
    assert(calculate(-4, 5, "+") == "-4 + 5 = 1");
}

unittest
{
    // Task 2: Refuse other operations

    import std.exception : assertThrown, collectExceptionMsg;

    // Subtraction is not offered
    assertThrown!Exception(calculate(100, 10, "-"));

    // The message names the operation
    assert(collectExceptionMsg(calculate(100, 10, "-"))
        == "Unknown operation: -");

    // An empty operation
    assertThrown!Exception(calculate(8, 2, ""));

    // The message for an empty operation
    assert(collectExceptionMsg(calculate(8, 2, ""))
        == "The operation is empty");
}

unittest
{
    // Task 3: Refuse to divide by zero

    import std.exception : assertThrown, collectExceptionMsg;

    // Dividing by zero
    assertThrown!Exception(calculate(512, 0, "/"));

    // The message for dividing by zero
    assert(collectExceptionMsg(calculate(512, 0, "/"))
        == "Division by zero is not allowed");

    // Zero divided by a number is fine
    assert(calculate(0, 8, "/") == "0 / 8 = 0");

    // Zero elsewhere is fine
    assert(calculate(8, 0, "*") == "8 * 0 = 0");
}

unittest
{
    // Task 4: Report the problem

    // A good calculation
    assert(report(1, 2, "+") == "1 + 2 = 3");

    // Dividing by zero
    assert(report(1, 0, "/") == "Error: Division by zero is not allowed");

    // An unknown operation
    assert(report(1, 2, "%") == "Error: Unknown operation: %");

    // An empty operation
    assert(report(1, 2, "") == "Error: The operation is empty");
}

unittest
{
    // Task 5: Count the failures

    import std.exception : assertThrown;

    int failures = 0;

    // The result
    assert(countedCalculate(2, 3, "*", failures) == "2 * 3 = 6");

    // A calculation that works is not counted
    assert(failures == 0);

    // A failure is still thrown
    assertThrown!Exception(countedCalculate(2, 0, "/", failures));

    // A failure is counted
    assert(failures == 1);

    // An unknown operation is still thrown
    assertThrown!Exception(countedCalculate(2, 3, "?", failures));

    // Every kind of failure counts
    assert(failures == 2);
}
