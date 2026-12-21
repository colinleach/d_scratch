module remote_control_competition;

interface RemoteControlCar
{
    // Add the methods here
}

interface Named
{
    // Add the method here
}

class ProductionCar
{
    // Add the fields here

    void drive()
    {
        assert(false, "Please implement the drive function");
    }

    int distanceTravelled()
    {
        assert(false, "Please implement the distanceTravelled function");
    }

    override int opCmp(Object other)
    {
        assert(false, "Please implement the opCmp function");
    }

    string name()
    {
        assert(false, "Please implement the name function");
    }
}

class ExperimentalCar
{
    // Add the fields here

    void drive()
    {
        assert(false, "Please implement the drive function");
    }

    int distanceTravelled()
    {
        assert(false, "Please implement the distanceTravelled function");
    }
}

void race(RemoteControlCar car, int times)
{
    assert(false, "Please implement the race function");
}

int totalDistance(RemoteControlCar[] cars)
{
    assert(false, "Please implement the totalDistance function");
}

ProductionCar[] rankCars(ProductionCar[] cars)
{
    assert(false, "Please implement the rankCars function");
}

string[] namesOf(Object[] things)
{
    assert(false, "Please implement the namesOf function");
}

unittest
{
    // Task 1: Share an interface

    static if (carsShareInterface)
    {
        RemoteControlCar production = new ProductionCar;
        RemoteControlCar experimental = new ExperimentalCar;

        // A new car has not moved
        assert(production.distanceTravelled() == 0);

        production.drive();

        // A production car drives 10
        assert(production.distanceTravelled() == 10);

        experimental.drive();

        // An experimental car drives 20
        assert(experimental.distanceTravelled() == 20);

        production.drive();

        // The distance adds up
        assert(production.distanceTravelled() == 20);
    }
    else
    {
        assert(false, "Please add the methods to RemoteControlCar, and implement it in both car classes");
    }
}

// These check for the parts that you add, which the tests use
enum carsShareInterface = __traits(compiles, {
    RemoteControlCar first = new ProductionCar;
    RemoteControlCar second = new ExperimentalCar;
    first.drive();
    int distance = second.distanceTravelled();
});

enum productionCarIsRankable = __traits(compiles, {
    ProductionCar car = new ProductionCar;
    car.victories = 1;
});

enum productionCarIsNamed = __traits(compiles, {
    Named named = new ProductionCar;
    string name = named.name();
});

unittest
{
    // Task 2: Race a car

    static if (carsShareInterface)
    {
        auto production = new ProductionCar;
        race(production, 3);

        // Three drives
        assert(production.distanceTravelled() == 30);

        auto experimental = new ExperimentalCar;
        race(experimental, 2);

        // Another kind of car
        assert(experimental.distanceTravelled() == 40);

        race(experimental, 0);

        // No drives
        assert(experimental.distanceTravelled() == 40);
    }
}

unittest
{
    // Task 3: Add up the distances

    static if (carsShareInterface)
    {
        RemoteControlCar production = new ProductionCar;
        RemoteControlCar experimental = new ExperimentalCar;
        RemoteControlCar[] cars = [production, experimental];
        production.drive();
        experimental.drive();

        // Two kinds of car
        assert(totalDistance(cars) == 30);

        // No cars
        assert(totalDistance([]) == 0);
    }
}

unittest
{
    // Task 4: Rank the production cars

    static if (productionCarIsRankable)
    {
        auto first = new ProductionCar;
        auto second = new ProductionCar;
        auto third = new ProductionCar;
        first.victories = 3;
        second.victories = 1;
        third.victories = 2;

        // Fewer victories is smaller
        assert(second < first);

        // More victories is larger
        assert(first > third);

        auto cars = [first, second, third];
        auto ranked = rankCars(cars);

        // The fewest victories come first
        assert(ranked[0] is second && ranked[1] is third && ranked[2] is first);

        // The cars given keep their order
        assert(cars[0] is first && cars[1] is second);

        // No cars
        assert(rankCars([]).length == 0);
    }
    else
    {
        assert(false, "Please add the victories field to ProductionCar");
    }
}

unittest
{
    // Task 5: Name the cars

    static if (productionCarIsNamed)
    {
        Object[] things = [new ProductionCar, new ExperimentalCar, new Object, new ProductionCar];

        // Only the things with a name
        assert(namesOf(things) == ["production car", "production car"]);

        // Nothing with a name
        assert(namesOf([new ExperimentalCar]).length == 0);
    }
    else
    {
        assert(false, "Please add the method to Named, and implement it in ProductionCar");
    }
}
