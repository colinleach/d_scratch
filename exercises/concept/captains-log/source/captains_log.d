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

    bool[string] seen;

    foreach (i; 0 .. 1000)
    {
        seen[randomPlanetClass()] = true;
    }

    // Every class comes up
    assert(seen.length == 10);

    // Each of them is one of the ten classes
    foreach (name; ["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"])
    {
        assert(name in seen);
    }
}

unittest
{
    // Task 2: Generate a registry number

    import std.conv : to;

    int lowest = 9999;
    int highest = 1000;

    foreach (i; 0 .. 1000)
    {
        immutable registry = randomShipRegistryNumber();

        // The form is NCC- and four digits
        assert(registry.length == 8 && registry[0 .. 4] == "NCC-");

        immutable number = registry[4 .. $].to!int;

        // The number is from 1000 to 9999
        assert(number >= 1000 && number <= 9999);

        lowest = number < lowest ? number : lowest;
        highest = number > highest ? number : highest;
    }

    // The numbers are spread out
    assert(lowest < 2000 && highest > 9000);
}

unittest
{
    // Task 3: Generate a stardate

    double lowest = 42_000;
    double highest = 41_000;

    foreach (i; 0 .. 1000)
    {
        immutable date = randomStardate();

        // The stardate is in the first season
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

        // The stardate is in the first season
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
    bool[string] seen;

    foreach (i; 0 .. 200)
    {
        const picked = pickStarships(ships, 2);

        // Two ships are picked
        assert(picked.length == 2);

        // They are different
        assert(picked[0] != picked[1]);

        // They come from the list
        assert(ships.canFind(picked[0]) && ships.canFind(picked[1]));

        seen[picked[0]] = true;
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

    const rolls = rollDice(1000, 7);

    // The number of dice asked for
    assert(rolls.length == 1000);

    foreach (roll; rolls)
    {
        // Each die shows 1 to 6
        assert(roll >= 1 && roll <= 6);
    }

    // The same seed gives the same rolls
    assert(rollDice(1000, 7) == rolls);

    // Another seed gives other rolls
    assert(rollDice(1000, 8) != rolls);
}
