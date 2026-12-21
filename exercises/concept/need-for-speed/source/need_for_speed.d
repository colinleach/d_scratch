module need_for_speed;

struct Car
{
    // Add the fields and the constructor here

    void drive()
    {
        assert(false, "Please implement the drive function");
    }
}

struct Track
{
    // Add the field here
}

bool canFinish(Car car, Track track)
{
    assert(false, "Please implement the canFinish function");
}

void driveTrack(ref Car car, Track track)
{
    assert(false, "Please implement the driveTrack function");
}

unittest
{
    // Task 1: Create a remote controlled car

    static if (carIsDeclared)
    {
        Car car = Car(5, 2);

        // The speed
        assert(car.speed == 5);

        // The battery drain
        assert(car.batteryDrain == 2);

        // A new battery is full
        assert(car.battery == 100);

        // A new car has not moved
        assert(car.distance == 0);

        Car fast = Car(20, 7);

        // Another car
        assert(fast.speed == 20 && fast.batteryDrain == 7);
    }
    else
    {
        assert(false, "Please add the fields speed, batteryDrain, battery and distance, and the constructor, to Car");
    }
}

// These check for the fields and the constructor, which the tests use
enum carIsDeclared = __traits(hasMember, Car, "__ctor") && __traits(compiles, {
    Car car = Car(5, 2);
    int sum = car.speed + car.batteryDrain + car.battery + car.distance;
});

enum trackIsDeclared = __traits(compiles, {
    int length = Track(800).distance;
});

unittest
{
    // Task 2: Create a race track

    static if (trackIsDeclared)
    {
        // A long track
        assert(Track(800).distance == 800);

        // A short track
        assert(Track(20).distance == 20);
    }
    else
    {
        assert(false, "Please add the field distance to Track");
    }
}

unittest
{
    // Task 3: Drive the car

    static if (carIsDeclared)
    {
        Car car = Car(5, 2);
        car.drive();

        // The car moves by its speed
        assert(car.distance == 5);

        // The battery drains
        assert(car.battery == 98);

        car.drive();

        // A second drive adds to the distance
        assert(car.distance == 10);

        Car thirsty = Car(7, 50);
        thirsty.drive();
        thirsty.drive();

        // The last of the battery can be used
        assert(thirsty.distance == 14 && thirsty.battery == 0);

        thirsty.drive();

        // An empty car does not move
        assert(thirsty.distance == 14 && thirsty.battery == 0);

        Car low = Car(10, 60);
        low.drive();
        low.drive();

        // Too little battery for another drive
        assert(low.distance == 10 && low.battery == 40);
    }
}

unittest
{
    // Task 4: Check if a car can finish a track

    static if (carIsDeclared && trackIsDeclared)
    {
        Car car = Car(5, 2);

        // A short track
        assert(canFinish(car, Track(100)));

        // Exactly as far as the car can go
        assert(canFinish(car, Track(250)));

        // Too far
        assert(!canFinish(car, Track(251)));

        // The car has not been driven
        assert(car.distance == 0 && car.battery == 100);

        foreach (i; 0 .. 10)
        {
            car.drive();
        }

        // A part used battery, far enough
        assert(canFinish(car, Track(200)));

        // A part used battery, too far
        assert(!canFinish(car, Track(201)));

        // Battery left over that is too little to use
        assert(!canFinish(Car(10, 30), Track(31)));
    }
}

unittest
{
    // Task 5: Drive a car around a track

    static if (carIsDeclared && trackIsDeclared)
    {
        Car car = Car(5, 2);
        driveTrack(car, Track(20));

        // The car stops at the end of the track
        assert(car.distance == 20);

        // The car that was given is the one driven
        assert(car.battery == 92);

        Car over = Car(5, 2);
        driveTrack(over, Track(22));

        // The last drive may pass the end
        assert(over.distance == 25);

        Car weak = Car(10, 50);
        driveTrack(weak, Track(100));

        // The car stops when the battery runs out
        assert(weak.distance == 20 && weak.battery == 0);

        Car low = Car(10, 60);
        driveTrack(low, Track(100));

        // The car stops when too little battery is left
        assert(low.distance == 10 && low.battery == 40);
    }
}
