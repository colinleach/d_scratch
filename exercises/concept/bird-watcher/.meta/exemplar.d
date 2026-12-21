module bird_watcher;

int totalBirdCount(int[] birdsPerDay)
{
    int total = 0;

    foreach (count; birdsPerDay)
    {
        total += count;
    }

    return total;
}

int birdsInWeek(int[] birdsPerDay, int week)
{
    immutable end = week * 7;

    if (end > birdsPerDay.length)
    {
        return 0;
    }

    int total = 0;

    foreach (day; end - 7 .. end)
    {
        total += birdsPerDay[day];
    }

    return total;
}

bool hasDayWithoutBirds(int[] birdsPerDay)
{
    foreach (count; birdsPerDay)
    {
        if (count == 0)
        {
            return true;
        }
    }

    return false;
}

int[7] fixBirdCountLog(int[7] birdsPerDay)
{
    foreach (day, ref count; birdsPerDay)
    {
        if (day % 2 == 0)
        {
            count++;
        }
    }

    return birdsPerDay;
}
