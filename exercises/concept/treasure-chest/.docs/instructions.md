# Instructions

In this exercise you are going to make a treasure chest that can hold a treasure of any type, and some tools for piles of treasure.

The file is nearly empty: the struct and the functions are all templates that you write.
The tests check for each one with `static if`, and stop with a message such as `Please write the unlock function template` while it is missing.

## 1. Define the treasure chest

Write a struct template `TreasureChest`, with one type parameter, the type of the treasure.
It has two fields, in this order: `password`, a `string`, and `treasure`, of the type parameter's type.

```d
TreasureChest!int("sesame", 100).treasure // => 100
```

## 2. Unlock a chest

Write a function template `unlock`, which takes a `TreasureChest` of some type, a `string`, `password`, and an `out` parameter for the treasure, and returns a `bool`.

If the password is that of the chest, it stores the treasure in the `out` parameter and returns `true`.
Otherwise it returns `false`, and the `out` parameter keeps the initial value of its type.

```d
auto chest = TreasureChest!int("sesame", 100);
int found;
unlock(chest, "sesame", found) // => true
found                          // => 100
```

## 3. Count copies in a pile

Write a function template `countCopies`, which takes an array of any type, `pile`, and a value of that type, `item`.
It returns, as an `int`, how many elements of the pile are equal to the item.

```d
countCopies([1, 2, 1, 1], 1) // => 3
```

## 4. Add up the value of a pile

Write a function template `totalValue`, which takes an array of numbers, `pile`, and returns their total, of the same type as the elements.
It only accepts numbers: a call with an array of strings does not compile.

```d
totalValue([10, 20, 30]) // => 60
totalValue([1.5, 2.25])  // => 3.75
```
