module hyperia_forex;

struct CurrencyAmount
{
    long amount;
    string currency;
    string memo;

    bool opEquals(const CurrencyAmount rhs) const
    {
        return amount == rhs.amount && currency == rhs.currency;
    }

    int opCmp(const CurrencyAmount rhs) const
    {
        if (amount < rhs.amount)
        {
            return -1;
        }

        return amount > rhs.amount ? 1 : 0;
    }

    CurrencyAmount opBinary(string op)(CurrencyAmount rhs) const
    if (op == "+" || op == "-")
    {
        static if (op == "+")
        {
            return CurrencyAmount(amount + rhs.amount, currency);
        }
        else
        {
            return CurrencyAmount(amount - rhs.amount, currency);
        }
    }

    CurrencyAmount opBinary(string op)(long factor) const
    if (op == "*")
    {
        return CurrencyAmount(amount * factor, currency);
    }

    CurrencyAmount opUnary(string op)() const
    if (op == "-")
    {
        return CurrencyAmount(-amount, currency);
    }

    void opOpAssign(string op)(CurrencyAmount rhs)
    if (op == "+" || op == "-")
    {
        static if (op == "+")
        {
            amount += rhs.amount;
        }
        else
        {
            amount -= rhs.amount;
        }
    }
}
