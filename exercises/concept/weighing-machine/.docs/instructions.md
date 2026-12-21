# Instructions

In this exercise you will model a weighing machine that works in kilograms.

The file declares the class `WeighingMachine` with the headers of its properties.
The fields and the constructor are for you to write.
The tests check for the constructor with `static if`, and stop with the message `Please add the fields and the constructor of WeighingMachine` while it is missing.

## 1. Set the precision

Each machine has a *precision*, the number of digits that it shows after the decimal point.

Write a constructor that takes the precision, an `int`.
Complete the `precision` property, which is read-only, and returns it.

```d
WeighingMachine machine = new WeighingMachine(3);
machine.precision // => 3
```

## 2. Set the weight

Complete the getter and the setter of the `weight` property, a `double`.
The weight of a new machine is 0.
The setter throws an `Exception` for a negative weight, and then keeps the old weight.

```d
machine.weight = 60.5;
machine.weight       // => 60.5
machine.weight = -10; // throws an Exception
```

## 3. Adjust for the tare

A machine takes an adjustment away from the weight, the *tare adjustment*, which may be any number.
Because of a fault in manufacturing, every new machine weighs 5 kilograms too much, so the adjustment of a new machine is 5.

Complete the getter and the setter of the `tareAdjustment` property, a `double`.

```d
machine.tareAdjustment // => 5
```

## 4. Show the weight

Complete the `displayWeight` property, which is read-only.
It returns, as a `string`, the weight minus the tare adjustment, with as many digits after the decimal point as the precision, followed by `" kg"`.

```d
machine.weight = 60.567;
machine.tareAdjustment = 10;
machine.displayWeight // => "50.567 kg"
```
