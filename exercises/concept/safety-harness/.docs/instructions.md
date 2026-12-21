# Instructions

Every safety harness at the circus is rated for a load in kilograms, and nobody goes up until the numbers have been checked.

The file declares the struct `Harness`, with a private field, `rating`, and the headers of its functions.
You write the bodies, and the contracts that guard them.
A broken contract stops with an `AssertError`, and the tests expect one.
If it does not come, the failure has a message such as `spareCapacity accepts a negative load`.

## 1. Rig a harness

Complete the constructor, which takes the `rating`, an `int`, and the `limit` function, which returns it.
A rating of zero or less is not a harness at all, so give the constructor an `in` contract.

```d
Harness(120).limit() // => 120
```

## 2. Work out the spare capacity

Complete `spareCapacity`, which takes an `int`, `load`, and returns, as an `int`, how much more the harness can take.

The load must not be negative, and must not be over the limit: state both in `in` contracts.
The result is never negative: state that in an `out` contract.
The tests cannot check an `out` contract, since a correct body never breaks it.

```d
Harness(120).spareCapacity(40) // => 80
```

## 3. Work out how full it is

Complete `percentUsed`, which takes an `int`, `load`, and returns, as an `int`, the load as a percentage of the limit, rounded down.

The load must not be negative, and the result is never negative: state each in a contract.
A load over the limit is allowed here.

```d
Harness(120).percentUsed(60) // => 50
```

## 4. Keep the harness rated

Worn harnesses have their rating reduced.

Complete `derate`, which takes an `int`, `amount`, takes it from the rating, and returns nothing.
The amount must not be negative: state that in an `in` contract.

The rating must be above zero for as long as the harness exists.
That is a rule of the whole struct, so state it once, in an `invariant`.

```d
Harness harness = Harness(120);
harness.derate(20);
harness.limit()     // => 100
harness.derate(100); // stops with an AssertError
```
