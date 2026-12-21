module need_for_speed;

struct Car
{
    int speed;
    int batteryDrain;
    int battery = 100;
    int distance;

    this(int speed, int batteryDrain)
    {
        this.speed = speed;
        this.batteryDrain = batteryDrain;
    }

    void drive()
    {
        if (battery >= batteryDrain)
        {
            distance += speed;
            battery -= batteryDrain;
        }
    }
}

struct Track
{
    int distance;
}

bool canFinish(Car car, Track track)
{
    return car.battery / car.batteryDrain * car.speed >= track.distance;
}

void driveTrack(ref Car car, Track track)
{
    while (car.distance < track.distance && car.battery >= car.batteryDrain)
    {
        car.drive();
    }
}
