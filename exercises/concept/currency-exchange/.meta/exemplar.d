module currency_exchange;

double exchangeMoney(double budget, double exchangeRate)
{
    return budget / exchangeRate;
}

double getChange(double budget, double exchangingValue)
{
    return budget - exchangingValue;
}

int getValueOfBills(int denomination, int numberOfBills)
{
    return denomination * numberOfBills;
}

int getNumberOfBills(double amount, int denomination)
{
    return cast(int)(amount / denomination);
}

double getLeftoverOfBills(double amount, int denomination)
{
    int bills = getNumberOfBills(amount, denomination);
    return amount - getValueOfBills(denomination, bills);
}

int exchangeableValue(double budget, double exchangeRate, int spread, int denomination)
{
    double rateWithFee = exchangeRate * (1 + spread / 100.0);
    double exchanged = exchangeMoney(budget, rateWithFee);
    int bills = getNumberOfBills(exchanged, denomination);
    return getValueOfBills(denomination, bills);
}
