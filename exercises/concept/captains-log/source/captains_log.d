module captains_log;

string randomPlanetClass()
{
    assert(false, "Please implement the randomPlanetClass function");
}

string randomShipRegistryNumber()
{
    assert(false, "Please implement the randomShipRegistryNumber function");
}

double randomStardate()
{
    assert(false, "Please implement the randomStardate function");
}

double roundedStardate()
{
    assert(false, "Please implement the roundedStardate function");
}

string[] pickStarships(const string[] starships, int count)
{
    assert(false, "Please implement the pickStarships function");
}

int[] rollDice(int count, uint seed)
{
    assert(false, "Please implement the rollDice function");
}

unittest
{
    // Task 1: Generate a random planet class

    import std.algorithm.searching : canFind;

    const classes = ["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"];
    string[] seen; // each class that has come up

    foreach (i; 0 .. 1000)
    {
        string name = randomPlanetClass();

        // It is one of the ten classes
        assert(canFind(classes, name));

        if (!canFind(seen, name))
        {
            seen ~= name;
        }
    }

    // Every class comes up
    assert(seen.length == 10);
}

unittest
{
    // Task 2: Generate a starship registry number

    // Texts of the same length are in the same order as the numbers in them
    string lowest = "NCC-9999";
    string highest = "NCC-1000";

    foreach (i; 0 .. 1000)
    {
        immutable registry = randomShipRegistryNumber();

        // The form is NCC- and four more characters
        assert(registry.length == 8 && registry[0 .. 4] == "NCC-");

        foreach (c; registry[4 .. $])
        {
            // Each of the four is a digit
            assert(c >= '0' && c <= '9');
        }

        // The number is 1000 or more
        assert(registry[4] != '0');

        lowest = registry < lowest ? registry : lowest;
        highest = registry > highest ? registry : highest;
    }

    // The numbers are spread out
    assert(lowest < "NCC-2000" && highest > "NCC-9000");
}

unittest
{
    // Task 3: Generate a stardate

    double lowest = 42_000;
    double highest = 41_000;

    foreach (i; 0 .. 1000)
    {
        immutable date = randomStardate();

        // The stardate is from 41000 up to 42000
        assert(date >= 41_000 && date < 42_000);

        lowest = date < lowest ? date : lowest;
        highest = date > highest ? date : highest;
    }

    // The stardates are spread out
    assert(lowest < 41_100 && highest > 41_900);
}

unittest
{
    // Task 4: Generate a rounded stardate

    import std.math : isClose, round;

    double lowest = 42_000;
    double highest = 41_000;

    foreach (i; 0 .. 1000)
    {
        immutable date = roundedStardate();

        // The stardate is from 41000 to 42000
        assert(date >= 41_000 && date <= 42_000);

        // There is at most one decimal place
        assert(isClose(date * 10, round(date * 10), 1e-12));

        lowest = date < lowest ? date : lowest;
        highest = date > highest ? date : highest;
    }

    // The stardates are spread out
    assert(lowest < 41_100 && highest > 41_900);
}

unittest
{
    // Task 5: Pick starships

    import std.algorithm.searching : canFind;

    const ships = ["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"];
    string[] seen; // each ship that has been picked first

    foreach (i; 0 .. 200)
    {
        const picked = pickStarships(ships, 2);

        // Two ships are picked
        assert(picked.length == 2);

        // They are different
        assert(picked[0] != picked[1]);

        // They come from the list
        assert(canFind(ships, picked[0]) && canFind(ships, picked[1]));

        if (!canFind(seen, picked[0]))
        {
            seen ~= picked[0];
        }
    }

    // Every ship can be picked
    assert(seen.length == 5);

    // The list keeps its order
    assert(ships[0] == "NCC-5011" && ships[4] == "NCC-1476");

    // All of the list can be picked
    assert(pickStarships(ships, 5).length == 5);
}

unittest
{
    // Task 6: Roll dice that can be repeated

    import std.algorithm.searching : canFind;

    const rolls = rollDice(1000, 7);

    // The number of dice asked for
    assert(rolls.length == 1000);

    foreach (roll; rolls)
    {
        // Each die shows 1 to 6
        assert(roll >= 1 && roll <= 6);
    }

    foreach (face; 1 .. 7)
    {
        // Every face from 1 to 6 comes up
        assert(canFind(rolls, face));
    }

    // The same seed gives the same rolls
    assert(rollDice(1000, 7) == rolls);

    // Another seed gives other rolls
    assert(rollDice(1000, 8) != rolls);
}
