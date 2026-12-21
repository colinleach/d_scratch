module annalyns_infiltration;

bool canFastAttack(bool knightIsAwake)
{
    assert(false, "Please implement the canFastAttack function");
}

bool canSpy(bool knightIsAwake, bool archerIsAwake, bool prisonerIsAwake)
{
    assert(false, "Please implement the canSpy function");
}

bool canSignalPrisoner(bool archerIsAwake, bool prisonerIsAwake)
{
    assert(false, "Please implement the canSignalPrisoner function");
}

bool canFreePrisoner(bool knightIsAwake, bool archerIsAwake, bool prisonerIsAwake, bool petDogIsPresent)
{
    assert(false, "Please implement the canFreePrisoner function");
}

unittest
{
    // Task 1: Check if a fast attack can be made

    // The knight is awake
    assert(!canFastAttack(true));

    // The knight is sleeping
    assert(canFastAttack(false));
}

unittest
{
    // Task 2: Check if the group can be spied upon

    // Everyone is sleeping
    assert(!canSpy(false, false, false));

    // Only the prisoner is awake
    assert(canSpy(false, false, true));

    // Only the archer is awake
    assert(canSpy(false, true, false));

    // Only the knight is sleeping
    assert(canSpy(false, true, true));

    // Only the knight is awake
    assert(canSpy(true, false, false));

    // Only the archer is sleeping
    assert(canSpy(true, false, true));

    // Only the prisoner is sleeping
    assert(canSpy(true, true, false));

    // Everyone is awake
    assert(canSpy(true, true, true));
}

unittest
{
    // Task 3: Check if the prisoner can be signaled

    // Archer sleeping, prisoner sleeping
    assert(!canSignalPrisoner(false, false));

    // Archer sleeping, prisoner awake
    assert(canSignalPrisoner(false, true));

    // Archer awake, prisoner sleeping
    assert(!canSignalPrisoner(true, false));

    // Archer awake, prisoner awake
    assert(!canSignalPrisoner(true, true));
}

unittest
{
    // Task 4: Check if the prisoner can be freed

    // The arguments are: knight is awake, archer is awake,
    // prisoner is awake, pet dog is present

    // No dog: everyone is sleeping
    assert(!canFreePrisoner(false, false, false, false));

    // No dog: only the prisoner is awake
    assert(canFreePrisoner(false, false, true, false));

    // No dog: only the archer is awake
    assert(!canFreePrisoner(false, true, false, false));

    // No dog: only the knight is sleeping
    assert(!canFreePrisoner(false, true, true, false));

    // No dog: only the knight is awake
    assert(!canFreePrisoner(true, false, false, false));

    // No dog: only the archer is sleeping
    assert(!canFreePrisoner(true, false, true, false));

    // No dog: only the prisoner is sleeping
    assert(!canFreePrisoner(true, true, false, false));

    // No dog: everyone is awake
    assert(!canFreePrisoner(true, true, true, false));

    // With the dog: everyone is sleeping
    assert(canFreePrisoner(false, false, false, true));

    // With the dog: only the prisoner is awake
    assert(canFreePrisoner(false, false, true, true));

    // With the dog: only the archer is awake
    assert(!canFreePrisoner(false, true, false, true));

    // With the dog: only the knight is sleeping
    assert(!canFreePrisoner(false, true, true, true));

    // With the dog: only the knight is awake
    assert(canFreePrisoner(true, false, false, true));

    // With the dog: only the archer is sleeping
    assert(canFreePrisoner(true, false, true, true));

    // With the dog: only the prisoner is sleeping
    assert(!canFreePrisoner(true, true, false, true));

    // With the dog: everyone is awake
    assert(!canFreePrisoner(true, true, true, true));
}
