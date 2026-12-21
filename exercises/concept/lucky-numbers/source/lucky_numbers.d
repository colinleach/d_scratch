module lucky_numbers;

int twoSum(const int[] first, const int[] second)
{
    assert(false, "Please implement the twoSum function");
}

bool luckyNumber(int number)
{
    assert(false, "Please implement the luckyNumber function");
}

string errorMessage(string input)
{
    assert(false, "Please implement the errorMessage function");
}

int wholeCoins(double winnings)
{
    assert(false, "Please implement the wholeCoins function");
}

string winningsMessage(string input)
{
    assert(false, "Please implement the winningsMessage function");
}

unittest
{
    // Task 1: Add the numbers on the slot machine

    // Two groups of wheels
    assert(twoSum([1, 2, 3], [0, 7]) == 130);

    // Single digits
    assert(twoSum([5], [9]) == 14);

    // A zero at the end
    assert(twoSum([1, 0, 0], [2, 0]) == 120);

    // Long groups
    assert(twoSum([9, 9, 9, 9, 9, 9], [1]) == 1_000_000);
}

unittest
{
    // Task 2: Recognize a lucky number

    // An even number of digits
    assert(luckyNumber(1441));

    // An odd number of digits
    assert(luckyNumber(12321));

    // A single digit
    assert(luckyNumber(7));

    // Not a palindrome
    assert(!luckyNumber(123));

    // Only the ends match
    assert(!luckyNumber(12341));

    // A zero at the end
    assert(!luckyNumber(10));
}

unittest
{
    // Task 3: Check what the user typed

    // A whole number
    assert(errorMessage("123") == "");

    // A negative number
    assert(errorMessage("-4") == "");

    // A number with a decimal point
    assert(errorMessage("0.5") == "");

    // Nothing typed
    assert(errorMessage("") == "Required field");

    // Not a number
    assert(errorMessage("abc") == "Must be a number besides 0");

    // Digits followed by letters
    assert(errorMessage("12abc") == "Must be a number besides 0");

    // Zero
    assert(errorMessage("0") == "Must be a number besides 0");

    // Zero with a decimal point
    assert(errorMessage("0.0") == "Must be a number besides 0");
}

unittest
{
    // Task 4: Pay out whole coins

    // The fraction is dropped
    assert(wholeCoins(12.75) == 12);

    // Even a large fraction
    assert(wholeCoins(0.999) == 0);

    // No fraction
    assert(wholeCoins(40.0) == 40);
}

unittest
{
    // Task 5: Announce the winnings

    // A fraction is dropped
    assert(winningsMessage("12.75") == "You win 12 coins!");

    // A whole number
    assert(winningsMessage("300") == "You win 300 coins!");

    // Nothing typed
    assert(winningsMessage("") == "Required field");

    // Not a number
    assert(winningsMessage("lots") == "Must be a number besides 0");

    // Zero
    assert(winningsMessage("0") == "Must be a number besides 0");
}
