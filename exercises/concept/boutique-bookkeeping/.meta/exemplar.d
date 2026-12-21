module boutique_bookkeeping;

import std.algorithm;
import std.array : array;
import std.format : format;

struct Item
{
    string name;
    int price; // 0 when no price has been set
}

Item[] sortByPrice(const Item[] inventory)
{
    Item[] sorted = inventory.dup;
    sorted.sort!((a, b) => a.price < b.price);

    return sorted;
}

Item[] withMissingPrice(const Item[] inventory)
{
    return inventory.dup.filter!(item => item.price == 0).array;
}

size_t expensiveItems(const Item[] inventory, int threshold)
{
    return inventory.count!(item => item.price > threshold);
}

Item cheapestItem(const Item[] inventory)
{
    return inventory.minElement!(item => item.price);
}

int totalPrice(const Item[] inventory)
{
    return inventory.map!(item => item.price).sum;
}

string[] priceTags(const Item[] inventory)
{
    return inventory
        .filter!(item => item.price > 0)
        .map!(item => format("%s: $%d", item.name, item.price))
        .array;
}
