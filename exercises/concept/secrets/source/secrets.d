module secrets;

uint shiftBack(uint value, int places)
{
    assert(false, "Please implement the shiftBack function");
}

uint setBits(uint value, uint mask)
{
    assert(false, "Please implement the setBits function");
}

uint flipBits(uint value, uint mask)
{
    assert(false, "Please implement the flipBits function");
}

uint clearBits(uint value, uint mask)
{
    assert(false, "Please implement the clearBits function");
}

bool isBitSet(uint value, int position)
{
    assert(false, "Please implement the isBitSet function");
}

unittest
{
    // Task 1: Shift back the bits

    // Two places
    assert(shiftBack(0b1001, 2) == 0b0010);

    // No places
    assert(shiftBack(0b1001, 0) == 0b1001);

    // The top bit is set, and zeros come in
    assert(shiftBack(0x8000_0000, 4) == 0x0800_0000);
}

unittest
{
    // Task 2: Set some bits

    // Set one bit
    assert(setBits(0b0110, 0b0101) == 0b0111);

    // An empty mask
    assert(setBits(0b0110, 0) == 0b0110);

    // Every bit
    assert(setBits(0x0F0F_0F0F, 0xF0F0_F0F0) == 0xFFFF_FFFF);
}

unittest
{
    // Task 3: Flip specific bits

    // Flip two bits
    assert(flipBits(0b1100, 0b0101) == 0b1001);

    // An empty mask
    assert(flipBits(0b1100, 0) == 0b1100);

    // Every bit
    assert(flipBits(0x0000_FFFF, 0xFFFF_FFFF) == 0xFFFF_0000);
}

unittest
{
    // Task 4: Clear specific bits

    // Clear one bit
    assert(clearBits(0b0110, 0b0101) == 0b0010);

    // An empty mask
    assert(clearBits(0b0110, 0) == 0b0110);

    // Clear the lower half
    assert(clearBits(0xFFFF_FFFF, 0x0000_FFFF) == 0xFFFF_0000);
}

unittest
{
    // Task 5: Check a single bit

    // The rightmost bit is set
    assert(isBitSet(0b0101, 0));

    // A bit that is not set
    assert(!isBitSet(0b0101, 1));

    // A higher bit that is set
    assert(isBitSet(0b0101, 2));

    // A bit beyond the number
    assert(!isBitSet(0b0101, 10));

    // The leftmost bit
    assert(isBitSet(0x8000_0000, 31));
}
