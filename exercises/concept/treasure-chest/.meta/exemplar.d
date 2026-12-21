module treasure_chest;

import std.traits : isNumeric;

struct TreasureChest(T)
{
    string password;
    T treasure;
}

bool unlock(T)(TreasureChest!T chest, string password, out T treasure)
{
    if (password != chest.password)
    {
        return false;
    }

    treasure = chest.treasure;

    return true;
}

int countCopies(T)(T[] pile, T item)
{
    int count = 0;

    foreach (value; pile)
    {
        if (value == item)
        {
            count++;
        }
    }

    return count;
}

T totalValue(T)(T[] pile)
if (isNumeric!T)
{
    T total = 0;

    foreach (value; pile)
    {
        total += value;
    }

    return total;
}
