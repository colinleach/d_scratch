module annalyns_infiltration;

bool canFastAttack(bool knightIsAwake)
{
    return !knightIsAwake;
}

bool canSpy(bool knightIsAwake, bool archerIsAwake, bool prisonerIsAwake)
{
    return knightIsAwake || archerIsAwake || prisonerIsAwake;
}

bool canSignalPrisoner(bool archerIsAwake, bool prisonerIsAwake)
{
    return !archerIsAwake && prisonerIsAwake;
}

bool canFreePrisoner(bool knightIsAwake, bool archerIsAwake, bool prisonerIsAwake, bool petDogIsPresent)
{
    return !archerIsAwake && (petDogIsPresent || (!knightIsAwake && prisonerIsAwake));
}
