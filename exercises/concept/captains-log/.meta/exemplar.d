module captains_log;

import std.format : format;
import std.random : choice, Random, randomShuffle, uniform;

string randomPlanetClass()
{
    return choice(["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"]);
}

string randomShipRegistryNumber()
{
    return format("NCC-%d", uniform!"[]"(1000, 9999));
}

double randomStardate()
{
    return uniform(41_000.0, 42_000.0);
}

double roundedStardate()
{
    return uniform!"[]"(410_000, 420_000) / 10.0;
}

string[] pickStarships(const string[] starships, int count)
{
    string[] ships = starships.dup;
    randomShuffle(ships);

    return ships[0 .. count];
}

int[] rollDice(int count, uint seed)
{
    Random generator = Random(seed);
    int[] rolls;

    foreach (i; 0 .. count)
    {
        rolls ~= uniform(1, 7, generator);
    }

    return rolls;
}
