module remote_control_competition;

import std.algorithm.sorting : sort;

interface RemoteControlCar
{
    void drive();
    int distanceTravelled();
}

interface Named
{
    string name();
}

class ProductionCar : RemoteControlCar, Named
{
    int victories;
    private int distance;

    void drive()
    {
        distance += 10;
    }

    int distanceTravelled()
    {
        return distance;
    }

    override int opCmp(Object other)
    {
        ProductionCar car = cast(ProductionCar) other;

        if (victories < car.victories)
        {
            return -1;
        }

        return victories > car.victories ? 1 : 0;
    }

    string name()
    {
        return "production car";
    }
}

class ExperimentalCar : RemoteControlCar
{
    private int distance;

    void drive()
    {
        distance += 20;
    }

    int distanceTravelled()
    {
        return distance;
    }
}

void race(RemoteControlCar car, int times)
{
    foreach (i; 0 .. times)
    {
        car.drive();
    }
}

int totalDistance(RemoteControlCar[] cars)
{
    int total = 0;

    foreach (car; cars)
    {
        total += car.distanceTravelled();
    }

    return total;
}

ProductionCar[] rankCars(ProductionCar[] cars)
{
    ProductionCar[] ranked = cars.dup;
    sort(ranked);

    return ranked;
}

string[] namesOf(Object[] things)
{
    string[] names;

    foreach (thing; things)
    {
        if (auto named = cast(Named) thing)
        {
            names ~= named.name();
        }
    }

    return names;
}
