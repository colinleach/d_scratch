module treasure_chest;

// Add the TreasureChest struct and the function templates here

unittest
{
    // Task 1: Define the treasure chest

    static if (chestIsDeclared)
    {
        auto coins = TreasureChest!int("sesame", 100);

        // The password
        assert(coins.password == "sesame");

        // A number as treasure
        assert(coins.treasure == 100);

        auto map = TreasureChest!string("x", "a map");

        // A string as treasure
        assert(map.treasure == "a map");
    }
    else
    {
        assert(false, "Please write the TreasureChest struct template");
    }
}

// These check for the templates that you write, which the tests use
enum chestIsDeclared = __traits(compiles, __traits(identifier, TreasureChest));
enum unlockIsDeclared = __traits(compiles, __traits(identifier, unlock));
enum countCopiesIsDeclared = __traits(compiles, __traits(identifier, countCopies));
enum totalValueIsDeclared = __traits(compiles, __traits(identifier, totalValue));

unittest
{
    // Task 2: Unlock a chest

    static if (unlockIsDeclared)
    {
        auto coins = TreasureChest!int("sesame", 100);
        int found;

        // The right password opens it
        assert(unlock(coins, "sesame", found));

        // The treasure is handed over
        assert(found == 100);

        // A wrong password does not
        assert(!unlock(coins, "barley", found));

        // Then there is no treasure
        assert(found == 0);

        auto map = TreasureChest!string("x", "a map");
        string text;

        // Another kind of treasure
        assert(unlock(map, "x", text) && text == "a map");
    }
    else
    {
        assert(false, "Please write the unlock function template");
    }
}

unittest
{
    // Task 3: Count copies in a pile

    static if (countCopiesIsDeclared)
    {
        // Numbers
        assert(countCopies([1, 2, 1, 1], 1) == 3);

        // Strings
        assert(countCopies(["gem", "coin"], "coin") == 1);

        // Characters
        assert(countCopies(['a', 'b'], 'z') == 0);

        int[] empty;

        // An empty pile
        assert(countCopies(empty, 1) == 0);
    }
    else
    {
        assert(false, "Please write the countCopies function template");
    }
}

unittest
{
    // Task 4: Add up the value of a pile

    static if (totalValueIsDeclared)
    {
        // Whole numbers
        assert(totalValue([10, 20, 30]) == 60);

        // Numbers with fractions
        assert(totalValue([1.5, 2.25]) == 3.75);

        long[] big = [3_000_000_000, 3_000_000_000];

        // The type of the pile is kept
        assert(totalValue(big) == 6_000_000_000);

        // Strings cannot be added up
        assert(!__traits(compiles, totalValue(["gem"])));

        // Characters are not numbers
        assert(!__traits(compiles, totalValue(['a', 'b'])));
    }
    else
    {
        assert(false, "Please write the totalValue function template");
    }
}
