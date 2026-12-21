module cheese_club;

bool every(const int[] ratings, bool delegate(int) test)
{
    foreach (rating; ratings)
    {
        if (!test(rating))
        {
            return false;
        }
    }

    return true;
}

bool isEmphatic(const int[] ratings)
{
    return every(ratings, rating => rating == 1 || rating == 5);
}

int[][] filter(int[][] customers, bool delegate(const int[]) keep)
{
    int[][] kept;

    foreach (customer; customers)
    {
        if (keep(customer))
        {
            kept ~= customer;
        }
    }

    return kept;
}

int[][] emphatics(int[][] customers)
{
    return filter(customers, ratings => isEmphatic(ratings));
}

int[] map(const int[] ratings, int delegate(int) change)
{
    int[] changed;

    foreach (rating; ratings)
    {
        changed ~= change(rating);
    }

    return changed;
}

int[] toBinary(const int[] ratings)
{
    return map(ratings, rating => rating == 5 ? 1 : 0);
}

int[][] toBinaryMatrix(int[][] customers)
{
    int[][] matrix;

    foreach (customer; customers)
    {
        matrix ~= toBinary(customer);
    }

    return matrix;
}

bool delegate(int) atLeast(int minimum)
{
    return rating => rating >= minimum;
}
