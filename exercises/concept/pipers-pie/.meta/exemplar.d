module pipers_pie;

long factorial(int n)
{
    if (n <= 1)
    {
        return 1;
    }

    return n * factorial(n - 1);
}

long doubleFactorial(int n)
{
    if (n <= 1)
    {
        return 1;
    }

    return n * doubleFactorial(n - 2);
}

double pipersPi(int lastTerm)
{
    immutable double term = 2.0 * factorial(lastTerm) / doubleFactorial(2 * lastTerm + 1);

    if (lastTerm == 0)
    {
        return term;
    }

    return term + pipersPi(lastTerm - 1);
}
