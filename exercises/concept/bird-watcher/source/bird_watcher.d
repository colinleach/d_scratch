module bird_watcher;

int totalBirdCount(int[] birdsPerDay)
{
    assert(false, "Please implement the totalBirdCount function");
}

int birdsInWeek(int[] birdsPerDay, int week)
{
    assert(false, "Please implement the birdsInWeek function");
}

bool hasDayWithoutBirds(int[] birdsPerDay)
{
    assert(false, "Please implement the hasDayWithoutBirds function");
}

int[7] fixBirdCountLog(int[7] birdsPerDay)
{
    assert(false, "Please implement the fixBirdCountLog function");
}

unittest
{
    // Task 1: Count all the birds

    // Two weeks of counts
    assert(totalBirdCount([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1]) == 34);

    // A single day
    assert(totalBirdCount([4]) == 4);

    // No days at all
    assert(totalBirdCount([]) == 0);
}

unittest
{
    // Task 2: Count the birds in one week

    int[] log = [3, 0, 5, 1, 0, 4, 1, 0, 6, 2, 1, 7, 0, 2, 4, 4];

    // The first week
    assert(birdsInWeek(log, 1) == 14);

    // The second week
    assert(birdsInWeek(log, 2) == 18);

    // A week with only some of its days
    assert(birdsInWeek(log, 3) == 0);

    // A week after the end of the log
    assert(birdsInWeek(log, 5) == 0);

    // A log of exactly one week
    assert(birdsInWeek([1, 2, 1, 1, 3, 2, 2], 1) == 12);
}

unittest
{
    // Task 3: Check for a day without birds

    // A day in the middle has no birds
    assert(hasDayWithoutBirds([2, 5, 0, 7, 4, 1]));

    // The last day has no birds
    assert(hasDayWithoutBirds([2, 5, 1, 0]));

    // Every day has birds
    assert(!hasDayWithoutBirds([4, 1, 2, 2]));

    // No days at all
    assert(!hasDayWithoutBirds([]));
}

unittest
{
    // Task 4: Fix a counting mistake

    // Days 1, 3, 5 and 7 get one more bird
    assert(fixBirdCountLog([2, 5, 0, 7, 4, 1, 3]) == [3, 5, 1, 7, 5, 1, 4]);

    // A week without any birds
    assert(fixBirdCountLog([0, 0, 0, 0, 0, 0, 0]) == [1, 0, 1, 0, 1, 0, 1]);

    // Larger counts
    assert(fixBirdCountLog([9, 8, 9, 8, 9, 8, 9]) == [10, 8, 10, 8, 10, 8, 10]);
}
