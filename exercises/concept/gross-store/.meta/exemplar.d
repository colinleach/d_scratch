module gross_store;

import std.algorithm.sorting : sort;

int[string] units()
{
    return [
        "quarter_of_a_dozen": 3,
        "half_of_a_dozen": 6,
        "dozen": 12,
        "small_gross": 120,
        "gross": 144,
        "great_gross": 1728,
    ];
}

int[string] newBill()
{
    int[string] bill;

    return bill;
}

bool addItem(ref int[string] bill, const int[string] units, string item, string unit)
{
    if (unit !in units)
    {
        return false;
    }

    bill[item] += units[unit];

    return true;
}

bool removeItem(ref int[string] bill, const int[string] units, string item, string unit)
{
    if (item !in bill || unit !in units || bill[item] < units[unit])
    {
        return false;
    }

    bill[item] -= units[unit];

    if (bill[item] == 0)
    {
        bill.remove(item);
    }

    return true;
}

int itemQuantity(const int[string] bill, string item)
{
    return bill.get(item, 0);
}

int totalQuantity(const int[string] bill)
{
    int total = 0;

    foreach (quantity; bill)
    {
        total += quantity;
    }

    return total;
}

string[] itemNames(const int[string] bill)
{
    string[] names = bill.keys;
    sort(names);

    return names;
}
