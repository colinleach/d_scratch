module cheese_club;

bool every(const int[] ratings, bool delegate(int) test)
{
    assert(false, "Please implement the every function");
}

bool isEmphatic(const int[] ratings)
{
    assert(false, "Please implement the isEmphatic function");
}

int[][] filter(int[][] customers, bool delegate(const int[]) keep)
{
    assert(false, "Please implement the filter function");
}

int[][] emphatics(int[][] customers)
{
    assert(false, "Please implement the emphatics function");
}

int[] map(const int[] ratings, int delegate(int) change)
{
    assert(false, "Please implement the map function");
}

int[] toBinary(const int[] ratings)
{
    assert(false, "Please implement the toBinary function");
}

int[][] toBinaryMatrix(int[][] customers)
{
    assert(false, "Please implement the toBinaryMatrix function");
}

bool delegate(int) atLeast(int minimum)
{
    assert(false, "Please implement the atLeast function");
}

unittest
{
    // Task 1: Classify customers

    // Every rating passes
    assert(every([2, 3, 4], x => x > 0));

    // One rating fails
    assert(!every([2, 0, 4], x => x > 0));

    // The last rating fails
    assert(!every([2, 3, 0], x => x > 0));

    // With no ratings, none fails
    assert(every([], x => x > 0));

    int limit = 5;

    // A test that uses a variable
    assert(every([2, 3], x => x < limit));

    // Ratings of 1 and 5 only
    assert(isEmphatic([1, 5, 5, 1, 5]));

    // Ratings in between
    assert(!isEmphatic([2, 3, 4, 4, 1]));

    // One rating in between
    assert(!isEmphatic([1, 5, 3]));
}

unittest
{
    // Task 2: Pick out the emphatic customers

    // Keep the customers that pass
    assert(filter([[1, 2], [3], [4, 5]], r => r.length == 2) == [[1, 2], [4, 5]]);

    // No customer passes
    assert(filter([[1, 2], [3]], r => r.length == 9).length == 0);

    // Only the emphatic customers
    assert(emphatics([[2, 3, 5, 1, 1], [1, 1, 5, 5, 1], [4, 5, 5, 3, 2], [5, 5, 1, 1, 5]])
        == [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]);
}

unittest
{
    // Task 3: Change ratings to binary

    // Change every rating
    assert(map([1, 2, 3], x => 2 * x) == [2, 4, 6]);

    int[] ratings = [1, 2];
    int[] changed = map(ratings, x => x + 1);

    // The result has the new ratings
    assert(changed == [2, 3]);

    // The ratings given do not change
    assert(ratings == [1, 2]);

    // Fives become ones
    assert(toBinary([1, 1, 5, 5, 1]) == [0, 0, 1, 1, 0]);
}

unittest
{
    // Task 4: Make a matrix of ratings

    // Two customers
    assert(toBinaryMatrix([[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]])
        == [[0, 0, 1, 1, 0], [1, 1, 0, 0, 1]]);

    int[][] customers = [[1, 5]];
    int[][] matrix = toBinaryMatrix(customers);

    // One customer
    assert(matrix == [[0, 1]]);

    // The customers do not change
    assert(customers == [[1, 5]]);
}

unittest
{
    // Task 5: Make a rating test

    auto good = atLeast(4);

    // A rating above the minimum
    assert(good(5));

    // A rating at the minimum
    assert(good(4));

    // A rating below the minimum
    assert(!good(3));

    auto any = atLeast(1);

    // Each test keeps its own minimum
    assert(any(1) && !good(1));

    // The test works with every
    assert(every([4, 5, 4], atLeast(4)));
}
