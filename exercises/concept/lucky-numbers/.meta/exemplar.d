module lucky_numbers;

import std.conv : to;
import std.string : isNumeric;

int twoSum(const int[] first, const int[] second)
{
    int firstNumber = 0;

    foreach (digit; first)
    {
        firstNumber = firstNumber * 10 + digit;
    }

    int secondNumber = 0;

    foreach (digit; second)
    {
        secondNumber = secondNumber * 10 + digit;
    }

    return firstNumber + secondNumber;
}

bool luckyNumber(int number)
{
    immutable digits = to!string(number);

    foreach (i; 0 .. digits.length / 2)
    {
        if (digits[i] != digits[$ - 1 - i])
        {
            return false;
        }
    }

    return true;
}

string errorMessage(string input)
{
    if (input == "")
    {
        return "Required field";
    }

    if (!isNumeric(input) || to!double(input) == 0)
    {
        return "Must be a number besides 0";
    }

    return "";
}

int wholeCoins(double winnings)
{
    return cast(int) winnings;
}

string winningsMessage(string input)
{
    immutable error = errorMessage(input);

    if (error != "")
    {
        return error;
    }

    return "You win " ~ to!string(wholeCoins(to!double(input))) ~ " coins!";
}
