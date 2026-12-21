module hyperinflation_hits_hyperia;

import core.checkedint : muls;

long denomination(long base, long multiplier)
{
    bool overflow = false;
    immutable result = muls(base, multiplier, overflow);

    return overflow ? -1 : result;
}

bool fitsInInt(long amount)
{
    return amount >= int.min && amount <= int.max;
}

long payroll(int salary, int employees)
{
    return cast(long) salary * employees;
}

ubyte nextSerialNumber(ubyte serialNumber)
{
    return cast(ubyte)(serialNumber + 1);
}

bool canAfford(uint savings, int price)
{
    return price < 0 || savings >= price;
}
