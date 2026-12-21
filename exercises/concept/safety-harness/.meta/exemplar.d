module safety_harness;

struct Harness
{
    private int rating;

    invariant
    {
        assert(rating > 0, "the rating must be above zero");
    }

    this(int rating)
    in (rating > 0, "the rating must be above zero")
    {
        this.rating = rating;
    }

    int limit()
    {
        return rating;
    }

    int spareCapacity(int load)
    in (load >= 0)
    in (load <= rating)
    out (result; result >= 0)
    {
        return rating - load;
    }

    int percentUsed(int load)
    in (load >= 0)
    out (result; result >= 0)
    {
        return load * 100 / rating;
    }

    void derate(int amount)
    in (amount >= 0)
    {
        rating -= amount;
    }
}
