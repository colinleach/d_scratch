# Instructions

Lilly the alien has made a lot of lasagna with your help.
To thank you, Lilly wants to share the leftovers with you.
But first, Lilly has some ideas for making the lasagna functions easier to use.

The functions in the file are declared without any default values.
Writing the bodies of the functions, and adding the defaults to their declarations, is your job.
If a default is missing, the tests stop with a message such as `Please give minutesPerLayer a default value`.
The `static if` blocks in the tests do this: they check whether a call that leaves out an argument would compile.

## 1. Allow changing the preparation time

Lilly's family always took 19 minutes to prepare each layer, but other cooks are faster or slower.

Complete the `preparationTime` function, which takes two parameters:

- `numLayers`: the number of layers, an `int`;
- `minutesPerLayer`: the time to prepare one layer, an `int`, with a default of 19.

It returns, as an `int`, the preparation time in minutes.

```d
preparationTime(10, 15) // => 150
preparationTime(10)     // => 190
```

## 2. Allow changing the time in the oven

Lilly's family always cooked their lasagna for 337 minutes, but other aliens like their lasagna cooked for longer or shorter times.

Complete the `remainingMinutesInOven` function, which takes one parameter, `cookingStyle`, with a default of `"normal"`.
It is a `string`, a value that holds text, and strings can be compared with `==`, like numbers.

The function returns, as an `int`, the minutes in the oven:

| `cookingStyle`          | Minutes in the oven |
| ----------------------- | ------------------- |
| `"very short"`          | 137                 |
| `"shorter"`             | 237                 |
| `"normal"`, or left out | 337                 |
| `"longer"`              | 437                 |
| `"very long"`           | 537                 |

```d
remainingMinutesInOven("shorter") // => 237
remainingMinutesInOven()          // => 337
```

## 3. Split the leftovers

Now there is a lot of lasagna left over!
You and Lilly each go to look for containers in your cupboards.

Complete the `splitLeftovers` function, which takes three parameters:

- `weight`: the weight of the leftovers, an `int`;
- `human`: the number of containers that you found, an `int`, with a default of 10;
- `alien`: the number of containers that Lilly found, an `int`, with a default of 10.

Each container holds one unit of weight.
The function returns, as an `int`, the weight that does not fit into the containers.
There are never more containers than the weight of the leftovers.

```d
splitLeftovers(20, 10, 5) // => 5
splitLeftovers(20, 5)     // => 5
splitLeftovers(30)        // => 10
```

## 4. Share the leftovers

Some friends drop by, and everyone wants a fair share of the leftovers.

Complete the `shareLeftovers` function, which returns nothing, and takes four parameters:

- `weight`: the weight of the leftovers in grams, an `int`;
- `portion`: an `out int`, for the grams that each person gets, the same for everyone;
- `remainder`: an `out int`, for the grams left over after everyone has their portion;
- `people`: the number of people who share, an `int`, with a default of 2, for you and Lilly.

```d
int portion;
int remainder;
shareLeftovers(1000, portion, remainder, 3);
portion   // => 333
remainder // => 1
shareLeftovers(750, portion, remainder);
portion   // => 375
remainder // => 0
```

## 5. Work out the total cooking time

Lilly cooks the usual way: 19 minutes for each layer, then the normal time in the oven.

Complete the `totalCookingTime` function, which takes `numLayers`, an `int`.
It returns, as an `int`, the preparation time plus the time in the oven, in minutes.
Use your functions from tasks 1 and 2, leaving out the arguments that have the usual values.

```d
totalCookingTime(3) // => 394
```
