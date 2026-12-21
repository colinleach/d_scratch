module cars_assemble;

enum carsPerHourPerSpeed = 221;

double successRate(int speed)
{
    if (speed == 0)
    {
        return 0.0;
    }
    else if (speed <= 4)
    {
        return 1.0;
    }
    else if (speed <= 8)
    {
        return 0.9;
    }
    else if (speed == 9)
    {
        return 0.8;
    }
    else
    {
        return 0.77;
    }
}

double productionRatePerHour(int speed)
{
    return speed * carsPerHourPerSpeed * successRate(speed);
}

int workingItemsPerMinute(int speed)
{
    return cast(int)(productionRatePerHour(speed) / 60);
}
