# Instructions

In this exercise you are doing more work on remote control cars.

There are now two kinds of car, production cars and experimental ones, and they have to use the same test track.
Production cars are also doing well, and the team wants to publish a ranking of them.

The file declares the interfaces `RemoteControlCar` and `Named`, which are empty, and the classes `ProductionCar` and `ExperimentalCar` with the headers of their methods.
The methods of the interfaces, the fields of the classes, and the lists of the interfaces that the classes implement are for you to write.
Until you have written them, the tests stop with a message that says what is missing.

## 1. Share an interface

Give `RemoteControlCar` two methods: `void drive()` and `int distanceTravelled()`.
Make both car classes implement it.

Each drive takes a production car 10 units further, and an experimental car 20.
A new car has travelled 0.

```d
RemoteControlCar car = new ProductionCar;
car.drive();
car.distanceTravelled() // => 10
```

## 2. Race a car

Complete the `race` function, which takes a `RemoteControlCar`, `car`, and an `int`, `times`, and returns nothing.
It drives the car that many times.

```d
RemoteControlCar car = new ProductionCar;
race(car, 3);
car.distanceTravelled() // => 30
```

## 3. Add up the distances

Complete the `totalDistance` function, which takes a `RemoteControlCar[]`, `cars`, and returns, as an `int`, the distance that all of them have travelled.

```d
RemoteControlCar slow = new ProductionCar;
RemoteControlCar fast = new ExperimentalCar;
slow.drive();
fast.drive();
totalDistance([slow, fast]) // => 30
```

## 4. Rank the production cars

Give `ProductionCar` a public field, `victories`, an `int`.
Complete its `opCmp` method, so that a car with fewer victories is smaller.

Then complete the `rankCars` function, which takes a `ProductionCar[]`, `cars`, and returns a new array of the same cars, with the fewest victories first.
The array that was given does not change.

```d
auto first = new ProductionCar;
auto second = new ProductionCar;
first.victories = 3;
second.victories = 2;
rankCars([first, second]) // => second, then first
```

## 5. Name the cars

Give the interface `Named` the method `string name()`, and make `ProductionCar` implement it as well, returning `"production car"`.

Then complete the `namesOf` function, which takes an `Object[]`, `things`, and returns a `string[]`, the names of those things that implement `Named`, in order.
Other things are left out.

```d
namesOf([new ProductionCar, new ExperimentalCar]) // => ["production car"]
```
