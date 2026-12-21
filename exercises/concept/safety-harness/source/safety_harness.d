module safety_harness;

struct Harness
{
    private int rating;

    this(int rating)
    {
        assert(false, "Please implement the constructor");
    }

    int limit()
    {
        assert(false, "Please implement the limit function");
    }

    int spareCapacity(int load)
    {
        assert(false, "Please implement the spareCapacity function");
    }

    int percentUsed(int load)
    {
        assert(false, "Please implement the percentUsed function");
    }

    void derate(int amount)
    {
        assert(false, "Please implement the derate function");
    }
}

unittest
{
    // Task 1: Rig a harness

    import core.exception : AssertError;
    import std.exception : assertThrown;

    // The limit is the rating
    assert(Harness(120).limit() == 120);

    // A rating of one is allowed
    assert(Harness(1).limit() == 1);

    // A rating of zero is refused
    assertThrown!AssertError(Harness(0),
        "the constructor accepts a rating of zero");

    // A negative rating is refused
    assertThrown!AssertError(Harness(-5),
        "the constructor accepts a negative rating");
}

unittest
{
    // Task 2: Work out the spare capacity

    import core.exception : AssertError;
    import std.exception : assertThrown;

    Harness harness = Harness(120);

    // Some capacity is left
    assert(harness.spareCapacity(40) == 80);

    // A full harness
    assert(harness.spareCapacity(120) == 0);

    // An empty harness
    assert(harness.spareCapacity(0) == 120);

    // A negative load is refused
    assertThrown!AssertError(harness.spareCapacity(-1),
        "spareCapacity accepts a negative load");

    // A load over the limit is refused
    assertThrown!AssertError(harness.spareCapacity(121),
        "spareCapacity accepts a load over the limit");
}

unittest
{
    // Task 3: Work out how full it is

    import core.exception : AssertError;
    import std.exception : assertThrown;

    Harness harness = Harness(120);

    // Half full
    assert(harness.percentUsed(60) == 50);

    // Rounded down
    assert(harness.percentUsed(1) == 0);

    // Over the limit is allowed here
    assert(harness.percentUsed(180) == 150);

    // A negative load is refused
    assertThrown!AssertError(harness.percentUsed(-1),
        "percentUsed accepts a negative load");
}

unittest
{
    // Task 4: Keep the harness rated

    import core.exception : AssertError;
    import std.exception : assertThrown;

    Harness harness = Harness(120);
    harness.derate(20);

    // The limit goes down
    assert(harness.limit() == 100);

    harness.derate(99);

    // A very low limit is allowed
    assert(harness.limit() == 1);

    // The rating cannot reach zero
    assertThrown!AssertError(harness.derate(1),
        "a rating of zero is allowed to remain");

    // A negative amount is refused
    assertThrown!AssertError(Harness(120).derate(-1),
        "derate accepts a negative amount");

    Harness other = Harness(10);

    // Nor go below zero
    assertThrown!AssertError(other.derate(11),
        "a negative rating is allowed to remain");
}
