# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

You have four tasks, all related to the time spent cooking the lasagna.

## 1. Define the expected oven time in minutes

Complete the `expectedMinutesInOven` function, which takes no parameters.
It returns, as an `int`, how many minutes the lasagna should be in the oven.

According to the cooking book, that is 40 minutes.

```d
expectedMinutesInOven() // => 40
```

## 2. Calculate the preparation time in minutes

Complete the `preparationTimeInMinutes` function, which takes the number of layers in the lasagna, `layers`, as an `int`.
It returns, as an `int`, how many minutes you spent preparing the lasagna.
Each layer takes 2 minutes to prepare.

```d
preparationTimeInMinutes(4) // => 8
```

## 3. Calculate the remaining oven time in minutes

Complete the `remainingMinutesInOven` function, which takes the number of minutes the lasagna has already been in the oven, `actualMinutesInOven`, as an `int`.
It returns, as an `int`, how many more minutes the lasagna needs.

```d
remainingMinutesInOven(30) // => 10
```

## 4. Calculate the total working time in minutes

Complete the `totalTimeInMinutes` function, which takes two `int` parameters: the number of layers, `layers`, and the number of minutes the lasagna has been in the oven, `actualMinutesInOven`.
It returns, as an `int`, the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```d
totalTimeInMinutes(3, 20) // => 26
```
