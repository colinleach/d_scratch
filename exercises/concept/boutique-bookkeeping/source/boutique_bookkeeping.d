module boutique_bookkeeping;

struct Item
{
    string name;
    int price; // 0 when no price has been set
}

Item[] sortByPrice(const Item[] inventory)
{
    assert(false, "Please implement the sortByPrice function");
}

Item[] withMissingPrice(const Item[] inventory)
{
    assert(false, "Please implement the withMissingPrice function");
}

size_t expensiveItems(const Item[] inventory, int threshold)
{
    assert(false, "Please implement the expensiveItems function");
}

Item cheapestItem(const Item[] inventory)
{
    assert(false, "Please implement the cheapestItem function");
}

int totalPrice(const Item[] inventory)
{
    assert(false, "Please implement the totalPrice function");
}

string[] priceTags(const Item[] inventory)
{
    assert(false, "Please implement the priceTags function");
}

unittest
{
    // Task 1: Sort the inventory by price

    Item[] shop = [Item("Dress", 65), Item("Skirt", 50), Item("Socks", 20)];
    Item[] sorted = sortByPrice(shop);

    // Cheapest first
    assert(sorted == [Item("Socks", 20), Item("Skirt", 50), Item("Dress", 65)]);

    // The inventory keeps its order
    assert(shop[0] == Item("Dress", 65));

    // An empty inventory
    assert(sortByPrice([]).length == 0);
}

unittest
{
    // Task 2: Find the items with no price

    // One item without a price
    assert(withMissingPrice([Item("Shirt", 40), Item("Pants", 0), Item("Cap", 9)])
        == [Item("Pants", 0)]);

    // Several, in their order
    assert(withMissingPrice([Item("Tie", 0), Item("Belt", 3), Item("Bag", 0)])
        == [Item("Tie", 0), Item("Bag", 0)]);

    // None missing
    assert(withMissingPrice([Item("Belt", 3)]).length == 0);
}

unittest
{
    // Task 3: Count the expensive items

    const shop = [Item("Skirt", 50), Item("Coat", 120), Item("Hat", 25), Item("Dress", 80)];

    // Strictly above the threshold
    assert(expensiveItems(shop, 50) == 2);

    // Every item
    assert(expensiveItems(shop, 0) == 4);

    // No item
    assert(expensiveItems(shop, 120) == 0);
}

unittest
{
    // Task 4: Find the cheapest item

    const shop = [Item("Skirt", 50), Item("Coat", 120), Item("Hat", 25), Item("Dress", 80)];

    // The lowest price
    assert(cheapestItem(shop) == Item("Hat", 25));

    // The first item is the cheapest
    assert(cheapestItem([Item("Pin", 1), Item("Coat", 120)]) == Item("Pin", 1));
}

unittest
{
    // Task 5: Add up the prices

    const shop = [Item("Skirt", 50), Item("Coat", 120), Item("Hat", 25), Item("Dress", 80)];

    // The total of the prices
    assert(totalPrice(shop) == 275);

    // An empty inventory
    assert(totalPrice([]) == 0);
}

unittest
{
    // Task 6: Make the price tags

    // One tag for each item
    assert(priceTags([Item("Skirt", 50), Item("Hat", 25)]) == ["Skirt: $50", "Hat: $25"]);

    // Items with no price get no tag
    assert(priceTags([Item("Tie", 0), Item("Belt", 3)]) == ["Belt: $3"]);

    // An empty inventory
    assert(priceTags([]).length == 0);
}
