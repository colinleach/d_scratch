# Instructions

You are a keen bird watcher, who keeps track of how many birds have visited your garden.
Usually you keep a tally in a notebook, but to work with the data more easily, you have copied the counts into an array, with one count for each day.

## 1. Count all the birds

Complete the `totalBirdCount` function, which takes the bird counts per day, `birdsPerDay`, an `int[]`.
It returns, as an `int`, the total number of birds that you counted.
With no days, the total is 0.

```d
totalBirdCount([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1]) // => 34
```

## 2. Count the birds in one week

Complete the `birdsInWeek` function, which takes the counts per day, `birdsPerDay`, an `int[]`, and a week number, `week`, an `int`.
It returns, as an `int`, the total number of birds counted in that week.

Weeks are numbered from 1, and each week has 7 days: week 1 is the first 7 days of the log, week 2 the next 7, and so on.
If the log does not hold all 7 days of the week, return 0.

```d
birdsInWeek([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1], 2) // => 12
birdsInWeek([2, 5, 0, 7, 4, 1, 3, 0, 2, 5], 2)             // => 0
```

## 3. Check for a day without birds

Complete the `hasDayWithoutBirds` function, which takes the counts per day, `birdsPerDay`, an `int[]`.
It returns, as a `bool`, `true` if there was a day when no birds visited your garden, and `false` otherwise.

```d
hasDayWithoutBirds([2, 5, 0, 7, 4, 1]) // => true
```

## 4. Fix a counting mistake

You realize that one bird was always hiding in a far corner of the garden, so you did not count it.
That bird was in your garden on the first day of each week, and on every second day after that.

Complete the `fixBirdCountLog` function, which takes the counts for one week, `birdsPerDay`, an `int[7]`.
It returns, as an `int[7]`, the corrected counts: 1 is added for days 1, 3, 5 and 7, and the other days stay as they are.

```d
fixBirdCountLog([2, 5, 0, 7, 4, 1, 3]) // => [3, 5, 1, 7, 5, 1, 4]
```
