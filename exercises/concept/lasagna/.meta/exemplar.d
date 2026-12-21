module lasagna;

enum bakingMinutes = 40;
enum minutesPerLayer = 2;

int expectedMinutesInOven()
{
    return bakingMinutes;
}

int preparationTimeInMinutes(int layers)
{
    return layers * minutesPerLayer;
}

int remainingMinutesInOven(int actualMinutesInOven)
{
    return expectedMinutesInOven() - actualMinutesInOven;
}

int totalTimeInMinutes(int layers, int actualMinutesInOven)
{
    return preparationTimeInMinutes(layers) + actualMinutesInOven;
}
