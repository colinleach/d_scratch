module lillys_lasagna_leftovers;

int preparationTime(int numLayers, int minutesPerLayer)
{
    assert(false, "Please implement the preparationTime function");
}

int remainingMinutesInOven(string cookingStyle)
{
    assert(false, "Please implement the remainingMinutesInOven function");
}

int splitLeftovers(int weight, int human, int alien)
{
    assert(false, "Please implement the splitLeftovers function");
}

void shareLeftovers(int weight, out int portion, out int remainder, int people)
{
    assert(false, "Please implement the shareLeftovers function");
}

int totalCookingTime(int numLayers)
{
    assert(false, "Please implement the totalCookingTime function");
}

unittest
{
    // Task 1: Allow changing the preparation time

    // A faster cook
    assert(preparationTime(10, 15) == 150);

    // A slower cook
    assert(preparationTime(2, 30) == 60);

    // No layers
    assert(preparationTime(0, 19) == 0);

    // The next tests leave out an argument, so they need a default
    static if (__traits(compiles, preparationTime(10)))
    {
        // The usual time for each layer
        assert(preparationTime(10) == 190);

        // A single layer
        assert(preparationTime(1) == 19);
    }
    else
    {
        assert(false, "Please give minutesPerLayer a default value");
    }
}

unittest
{
    // Task 2: Allow changing the time in the oven

    // Very short
    assert(remainingMinutesInOven("very short") == 137);

    // Shorter
    assert(remainingMinutesInOven("shorter") == 237);

    // Normal
    assert(remainingMinutesInOven("normal") == 337);

    // Longer
    assert(remainingMinutesInOven("longer") == 437);

    // Very long
    assert(remainingMinutesInOven("very long") == 537);

    static if (__traits(compiles, remainingMinutesInOven()))
    {
        // No style given
        assert(remainingMinutesInOven() == 337);
    }
    else
    {
        assert(false, "Please give cookingStyle a default value");
    }
}

unittest
{
    // Task 3: Split the leftovers

    // Both numbers of containers given
    assert(splitLeftovers(20, 10, 5) == 5);

    // Few containers
    assert(splitLeftovers(25, 2, 3) == 20);

    static if (__traits(compiles, splitLeftovers(20, 5)))
    {
        // The alien's containers left out
        assert(splitLeftovers(20, 5) == 5);
    }
    else
    {
        assert(false, "Please give alien a default value");
    }

    static if (__traits(compiles, splitLeftovers(30)))
    {
        // Both numbers of containers left out
        assert(splitLeftovers(30) == 10);

        // Everything fits
        assert(splitLeftovers(20) == 0);
    }
    else
    {
        assert(false, "Please give human a default value");
    }
}

unittest
{
    // Task 4: Share the leftovers

    int portion;
    int remainder;

    shareLeftovers(1000, portion, remainder, 3);

    // Each of three people gets the same
    assert(portion == 333);

    // One gram is left over
    assert(remainder == 1);

    shareLeftovers(7, portion, remainder, 10);

    // Too little for everyone to get a gram
    assert(portion == 0);

    // All of it is left over
    assert(remainder == 7);

    static if (__traits(compiles, shareLeftovers(751, portion, remainder)))
    {
        shareLeftovers(751, portion, remainder);

        // Two people share when no number is given
        assert(portion == 375);

        // The gram that two people cannot share
        assert(remainder == 1);
    }
    else
    {
        assert(false, "Please give people a default value");
    }
}

unittest
{
    // Task 5: Work out the total cooking time

    // Several layers
    assert(totalCookingTime(3) == 394);

    // Many layers
    assert(totalCookingTime(10) == 527);

    // No layers
    assert(totalCookingTime(0) == 337);
}
