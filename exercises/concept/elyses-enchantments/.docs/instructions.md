# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier, she uses only the cards 1 to 10, so her stack of cards can be held in an array, an `int[]`.
The position of a card is its index in the array, starting from 0.
The *bottom* of the stack is the start of the array, at index 0, and the *top* is the end of the array.

A function that returns a changed stack must leave the stack that it was given as it was.
Every position that a function is given is inside the stack.

## 1. Retrieve a card from a stack

Complete the `getItem` function, which takes a stack, `stack`, an `int[]`, and a position, `position`, an `int`.
It returns, as an `int`, the card at that position.

```d
getItem([1, 2, 4, 1], 2) // => 4
```

## 2. Exchange a card in the stack

Perform some sleight of hand and exchange a card.

Complete the `setItem` function, which takes a stack, `stack`, an `int[]`, a position, `position`, an `int`, and a card, `replacementCard`, an `int`.
It returns, as an `int[]`, the stack with the replacement card at that position, in place of the card that was there.

```d
setItem([1, 2, 4, 1], 2, 6) // => [1, 2, 6, 1]
```

## 3. Insert a card at the top of the stack

Complete the `insertItemAtTop` function, which takes a stack, `stack`, an `int[]`, and a card, `newCard`, an `int`.
It returns, as an `int[]`, the stack with the new card at the top.

```d
insertItemAtTop([5, 9, 7, 1], 8) // => [5, 9, 7, 1, 8]
```

## 4. Remove a card from the stack

Complete the `removeItem` function, which takes a stack, `stack`, an `int[]`, and a position, `position`, an `int`.
It returns, as an `int[]`, the stack without the card at that position.

```d
removeItem([3, 2, 6, 4, 8], 2) // => [3, 2, 4, 8]
```

## 5. Remove the top card from the stack

Complete the `removeItemFromTop` function, which takes a stack, `stack`, an `int[]`, with at least one card.
It returns, as an `int[]`, the stack without its top card.

```d
removeItemFromTop([3, 2, 6, 4, 8]) // => [3, 2, 6, 4]
```

## 6. Insert a card at the bottom of the stack

Complete the `insertItemAtBottom` function, which takes a stack, `stack`, an `int[]`, and a card, `newCard`, an `int`.
It returns, as an `int[]`, the stack with the new card at the bottom.

```d
insertItemAtBottom([5, 9, 7, 1], 8) // => [8, 5, 9, 7, 1]
```

## 7. Remove a card from the bottom of the stack

Complete the `removeItemAtBottom` function, which takes a stack, `stack`, an `int[]`, with at least one card.
It returns, as an `int[]`, the stack without its bottom card.

```d
removeItemAtBottom([8, 5, 9, 7, 1]) // => [5, 9, 7, 1]
```

## 8. Check the size of the stack

Complete the `checkSizeOfStack` function, which takes a stack, `stack`, an `int[]`, and a number of cards, `stackSize`, an `int`.
It returns, as a `bool`, `true` if the stack has exactly that number of cards, and `false` otherwise.

```d
checkSizeOfStack([3, 2, 6, 4, 8], 4) // => false
```
