module lillys_lasagna_leftovers;

int preparationTime(int numLayers, int minutesPerLayer = 19)
{
    return numLayers * minutesPerLayer;
}

int remainingMinutesInOven(string cookingStyle = "normal")
{
    if (cookingStyle == "very short")
    {
        return 137;
    }
    else if (cookingStyle == "shorter")
    {
        return 237;
    }
    else if (cookingStyle == "longer")
    {
        return 437;
    }
    else if (cookingStyle == "very long")
    {
        return 537;
    }
    else
    {
        return 337;
    }
}

int splitLeftovers(int weight, int human = 10, int alien = 10)
{
    return weight - human - alien;
}

void shareLeftovers(int weight, out int portion, out int remainder, int people = 2)
{
    portion = weight / people;
    remainder = weight % people;
}

int totalCookingTime(int numLayers)
{
    return preparationTime(numLayers) + remainingMinutesInOven();
}
