module gross_store;

int[string] units()
{
    assert(false, "Please implement the units function");
}

int[string] newBill()
{
    assert(false, "Please implement the newBill function");
}

bool addItem(ref int[string] bill, const int[string] units, string item, string unit)
{
    assert(false, "Please implement the addItem function");
}

bool removeItem(ref int[string] bill, const int[string] units, string item, string unit)
{
    assert(false, "Please implement the removeItem function");
}

int itemQuantity(const int[string] bill, string item)
{
    assert(false, "Please implement the itemQuantity function");
}

int totalQuantity(const int[string] bill)
{
    assert(false, "Please implement the totalQuantity function");
}

string[] itemNames(const int[string] bill)
{
    assert(false, "Please implement the itemNames function");
}

unittest
{
    // Task 1: Store the units of measurement

    // A quarter of a dozen
    assert(units()["quarter_of_a_dozen"] == 3);

    // Half of a dozen
    assert(units()["half_of_a_dozen"] == 6);

    // A dozen
    assert(units()["dozen"] == 12);

    // A small gross
    assert(units()["small_gross"] == 120);

    // A gross
    assert(units()["gross"] == 144);

    // A great gross
    assert(units()["great_gross"] == 1728);

    // There are no other units
    assert(units().length == 6);
}

unittest
{
    // Task 2: Create a new bill

    // A new bill is empty
    assert(newBill().length == 0);
}

unittest
{
    // Task 3: Add an item to the bill

    int[string] bill;

    // A known unit is accepted
    assert(addItem(bill, units(), "carrot", "dozen"));

    // The item is on the bill
    assert(bill == ["carrot": 12]);

    addItem(bill, units(), "carrot", "half_of_a_dozen");

    // Adding again increases the quantity
    assert(bill == ["carrot": 18]);

    addItem(bill, units(), "grape", "gross");

    // A second item
    assert(bill == ["carrot": 18, "grape": 144]);

    // An unknown unit is refused
    assert(!addItem(bill, units(), "pear", "score"));

    // A refused item is not added
    assert(bill == ["carrot": 18, "grape": 144]);
}

unittest
{
    // Task 4: Remove an item from the bill

    int[string] bill = ["carrot": 18, "grape": 3];

    // An item that is not on the bill
    assert(!removeItem(bill, units(), "pear", "dozen"));

    // An unknown unit
    assert(!removeItem(bill, units(), "carrot", "score"));

    // More than there is on the bill
    assert(!removeItem(bill, units(), "grape", "half_of_a_dozen"));

    // A refused removal changes nothing
    assert(bill == ["carrot": 18, "grape": 3]);

    // Part of an item can be removed
    assert(removeItem(bill, units(), "carrot", "dozen"));

    // The quantity goes down
    assert(bill == ["carrot": 6, "grape": 3]);

    // All of an item can be removed
    assert(removeItem(bill, units(), "grape", "quarter_of_a_dozen"));

    // An item with nothing left leaves the bill
    assert(bill == ["carrot": 6]);
}

unittest
{
    // Task 5: Look up the quantity of an item

    const bill = ["carrot": 12, "grape": 3];

    // An item on the bill
    assert(itemQuantity(bill, "carrot") == 12);

    // Another item
    assert(itemQuantity(bill, "grape") == 3);

    // An item that is not there
    assert(itemQuantity(bill, "pear") == 0);
}

unittest
{
    // Task 6: Count everything on the bill

    const bill = ["carrot": 12, "grape": 3, "pear": 144];

    // Several items
    assert(totalQuantity(bill) == 159);

    int[string] empty;

    // An empty bill
    assert(totalQuantity(empty) == 0);
}

unittest
{
    // Task 7: List the items in order

    const bill = ["pear": 1, "carrot": 2, "grape": 3, "apple": 4, "fig": 5];

    // The names are in alphabetical order
    assert(itemNames(bill) == ["apple", "carrot", "fig", "grape", "pear"]);

    int[string] empty;

    // An empty bill
    assert(itemNames(empty).length == 0);
}
