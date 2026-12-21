module calculator_conundrum;

import std.exception : enforce;
import std.format : format;

string calculate(int first, int second, string operation)
{
    switch (operation)
    {
        case "+":
            return format("%d + %d = %d", first, second, first + second);
        case "*":
            return format("%d * %d = %d", first, second, first * second);
        case "/":
            enforce(second != 0, "Division by zero is not allowed");
            return format("%d / %d = %d", first, second, first / second);
        case "":
            throw new Exception("The operation is empty");
        default:
            throw new Exception("Unknown operation: " ~ operation);
    }
}

string report(int first, int second, string operation)
{
    try
    {
        return calculate(first, second, operation);
    }
    catch (Exception e)
    {
        return "Error: " ~ e.msg;
    }
}

string countedCalculate(int first, int second, string operation, ref int failures)
{
    scope(failure) failures++;

    return calculate(first, second, operation);
}
