# Instructions

A friend has sent you a message with an important secret.
To keep others from reading it, the friend has scrambled it by changing its bits.
You are to write the functions that help to decrypt it.

All the values and masks are `uint` numbers.

## 1. Shift back the bits

The first step is to undo a shift, by moving the bits back to the right.

Complete the `shiftBack` function, which takes a `uint`, `value`, and an `int`, `places`, from 0 to 31.
It returns the value moved that many places to the right, with zeros coming in on the left.

```d
shiftBack(0b1001, 2) // => 0b0010
```

## 2. Set some bits

Complete the `setBits` function, which takes `value` and `mask`.
It returns the value with a 1 in every position where the mask has a 1, and the other bits unchanged.

```d
setBits(0b0110, 0b0101) // => 0b0111
```

## 3. Flip specific bits

Complete the `flipBits` function, which takes `value` and `mask`.
It returns the value with every bit turned over where the mask has a 1, and the other bits unchanged.

```d
flipBits(0b1100, 0b0101) // => 0b1001
```

## 4. Clear specific bits

Complete the `clearBits` function, which takes `value` and `mask`.
It returns the value with a 0 in every position where the mask has a 1, and the other bits unchanged.

```d
clearBits(0b0110, 0b0101) // => 0b0010
```

## 5. Check a single bit

Complete the `isBitSet` function, which takes a `uint`, `value`, and an `int`, `position`, from 0 to 31, where 0 is the rightmost bit.
It returns a `bool`, `true` if the bit at that position is 1.

```d
isBitSet(0b0101, 2) // => true
isBitSet(0b0101, 1) // => false
```
