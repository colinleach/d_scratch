module secrets;

uint shiftBack(uint value, int places)
{
    return value >>> places;
}

uint setBits(uint value, uint mask)
{
    return value | mask;
}

uint flipBits(uint value, uint mask)
{
    return value ^ mask;
}

uint clearBits(uint value, uint mask)
{
    return value & ~mask;
}

bool isBitSet(uint value, int position)
{
    return (value & (1u << position)) != 0;
}
