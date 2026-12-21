# Instructions

In this exercise you will organize races between remote controlled cars.
Each car has its own speed and battery drain.

The file declares the structs `Car` and `Track`, and the headers of the functions.
The fields of the structs, and the constructor of `Car`, are for you to write.
Until you have written them, the tests stop with a message such as `Please add the field distance to Track`.

## 1. Create a remote controlled car

Give the struct `Car` these fields, all of type `int`:

- `speed`: the meters that the car covers each time you drive it;
- `batteryDrain`: the percentage of the battery that each drive uses, more than 0;
- `battery`: the percentage of the battery that is left, which is 100 for a new car;
- `distance`: the meters driven so far, which is 0 for a new car.

Then write a constructor that takes the `speed` and the `batteryDrain`, in that order.

```d
Car car = Car(5, 2);
car.battery  // => 100
car.distance // => 0
```

## 2. Create a race track

Give the struct `Track` one field, `distance`, an `int`, the length of the track in meters.

```d
Track track = Track(800);
track.distance // => 800
```

## 3. Drive the car

Complete the member function `drive`, which takes no parameters and returns nothing.
It drives the car once: the distance goes up by the speed, and the battery goes down by the battery drain.
If there is not enough battery for another drive, nothing changes.

```d
Car car = Car(5, 2);
car.drive();
car.distance // => 5
car.battery  // => 98
```

## 4. Check if a car can finish a track

Complete the `canFinish` function, which takes a `Car`, `car`, and a `Track`, `track`.
It returns, as a `bool`, `true` if the car can cover the length of the track with the battery that it has left, and `false` otherwise.
The car is at the start of the track, so the distance that it has driven before does not count.

```d
canFinish(Car(5, 2), Track(100)) // => true
canFinish(Car(5, 2), Track(300)) // => false
```

## 5. Drive a car around a track

Complete the `driveTrack` function, which returns nothing, and takes a `ref Car`, `car`, and a `Track`, `track`.
The car is new, at the start of the track.
The function drives it until its distance is at least the length of the track, or until the battery is too low for another drive.
If the tests never finish, the loop does not stop when the battery is too low.

```d
Car car = Car(5, 2);
driveTrack(car, Track(22));
car.distance // => 25
```
