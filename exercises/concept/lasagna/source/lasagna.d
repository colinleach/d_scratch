module lasagna;

int expectedMinutesInOven()
{
    assert(false, "Please implement the expectedMinutesInOven function");
}

int preparationTimeInMinutes(int layers)
{
    assert(false, "Please implement the preparationTimeInMinutes function");
}

int remainingMinutesInOven(int actualMinutesInOven)
{
    assert(false, "Please implement the remainingMinutesInOven function");
}

int totalTimeInMinutes(int layers, int actualMinutesInOven)
{
    assert(false, "Please implement the totalTimeInMinutes function");
}

unittest
{
    // Task 1: Define the expected oven time in minutes

    // The expected oven time is 40 minutes
    assert(expectedMinutesInOven() == 40);
}

unittest
{
    // Task 2: Calculate the preparation time in minutes

    // Preparation time for one layer
    assert(preparationTimeInMinutes(1) == 2);

    // Preparation time for several layers
    assert(preparationTimeInMinutes(4) == 8);

    // Preparation time for many layers
    assert(preparationTimeInMinutes(11) == 22);
}

unittest
{
    // Task 3: Calculate the remaining oven time in minutes

    // Just put in the oven
    assert(remainingMinutesInOven(0) == 40);

    // Part of the way through
    assert(remainingMinutesInOven(25) == 15);

    // Ready to come out
    assert(remainingMinutesInOven(40) == 0);
}

unittest
{
    // Task 4: Calculate the total working time in minutes

    // One layer, just put in the oven
    assert(totalTimeInMinutes(1, 0) == 2);

    // Several layers, part of the way through
    assert(totalTimeInMinutes(3, 20) == 26);

    // Many layers, ready to come out
    assert(totalTimeInMinutes(12, 40) == 64);
}
