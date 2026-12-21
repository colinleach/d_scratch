module lasagna_master;

int preparationTime(in string[] layers, int averageTime)
{
    assert(false, "Please implement the preparationTime function");
}

void quantities(in string[] layers, out int noodles, out double sauce)
{
    assert(false, "Please implement the quantities function");
}

void addSecretIngredient(in string[] friendsList, string[] myList)
{
    assert(false, "Please implement the addSecretIngredient function");
}

void addLayer(ref string[] layers, string layer)
{
    assert(false, "Please implement the addLayer function");
}

double[] scaleRecipe(in double[] amounts, int portions)
{
    assert(false, "Please implement the scaleRecipe function");
}

unittest
{
    // Task 1: Estimate the preparation time

    // Several layers
    assert(preparationTime(["sauce", "noodles", "sauce", "meat"], 3) == 12);

    // A different average time
    assert(preparationTime(["sauce", "noodles"], 5) == 10);

    // No layers
    assert(preparationTime([], 2) == 0);
}

unittest
{
    // Task 2: Compute the amounts of noodles and sauce
    import std.math : isClose;

    int noodles;
    double sauce;

    quantities(["sauce", "noodles", "sauce", "meat", "noodles"], noodles, sauce);

    // Grams of noodles
    assert(noodles == 100);

    // Liters of sauce
    assert(isClose(sauce, 0.4));

    quantities(["meat", "mozzarella"], noodles, sauce);

    // No noodle layers
    assert(noodles == 0);

    // No sauce layers
    assert(isClose(sauce, 0.0, 0.0, 1e-9));
}

unittest
{
    // Task 3: Add the secret ingredient

    string[] friendsList = ["noodles", "sauce", "kampot pepper"];
    string[] myList = ["noodles", "meat", "sauce", "?"];

    addSecretIngredient(friendsList, myList);

    // The last item of your list is replaced
    assert(myList == ["noodles", "meat", "sauce", "kampot pepper"]);

    // The friend's list is unchanged
    assert(friendsList == ["noodles", "sauce", "kampot pepper"]);
}

unittest
{
    // Task 4: Add a layer

    string[] layers = ["sauce", "noodles"];

    addLayer(layers, "mozzarella");

    // The new layer is at the end
    assert(layers == ["sauce", "noodles", "mozzarella"]);

    string[] empty;

    addLayer(empty, "sauce");

    // The first layer of an empty lasagna
    assert(empty == ["sauce"]);
}

unittest
{
    // Task 5: Scale the recipe
    import std.math : isClose;

    double[] amounts = [1.2, 3.6, 10.5];

    // Twice as many portions
    assert(isClose(scaleRecipe(amounts, 4), [2.4, 7.2, 21.0]));

    // An odd number of portions
    assert(isClose(scaleRecipe(amounts, 3), [1.8, 5.4, 15.75]));

    // The original amounts are unchanged
    assert(amounts == [1.2, 3.6, 10.5]);

    // No amounts
    assert(scaleRecipe([], 4).length == 0);
}
