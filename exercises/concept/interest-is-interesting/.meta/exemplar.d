module interest_is_interesting;

double interestRate(double balance)
{
    if (balance < 0)
    {
        return 3.213;
    }
    else if (balance < 1_000)
    {
        return 0.5;
    }
    else if (balance < 5_000)
    {
        return 1.621;
    }
    else
    {
        return 2.475;
    }
}

double interest(double balance)
{
    return balance * interestRate(balance) / 100;
}

double annualBalanceUpdate(double balance)
{
    return balance + interest(balance);
}

double balanceAfterYears(double balance, int years)
{
    double total = balance;
    foreach (year; 0 .. years)
    {
        total = annualBalanceUpdate(total);
    }
    return total;
}

int yearsBeforeDesiredBalance(double balance, double targetBalance)
{
    double total = balance;
    int years = 0;
    while (total < targetBalance)
    {
        total = annualBalanceUpdate(total);
        years++;
    }
    return years;
}
