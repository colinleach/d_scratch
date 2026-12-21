# Instructions

In this exercise you will simulate the first turn of a game of [Blackjack][wiki-blackjack].

You will receive two cards, and you can see one card of the dealer, which lies face up.
Each card is a `string`, such as `"ace"`, `"king"`, `"three"` or `"two"`.
The cards have these values:

| Card    | Value | Card    | Value |
| ------- | ----- | ------- | ----- |
| `ace`   | 11    | `eight` | 8     |
| `two`   | 2     | `nine`  | 9     |
| `three` | 3     | `ten`   | 10    |
| `four`  | 4     | `jack`  | 10    |
| `five`  | 5     | `queen` | 10    |
| `six`   | 6     | `king`  | 10    |
| `seven` | 7     | other   | 0     |

In the usual rules an ace can count as 1 or as 11, but in this exercise it always counts as 11.

## 1. Calculate the value of a card

Complete the `parseCard` function, which takes one parameter, `card`, a `string`, and returns its value, an `int`.

```d
parseCard("ace") // => 11
```

## 2. Decide what to do on the first turn

On the first turn you choose one of these actions:

- stand, written `"S"`;
- hit, written `"H"`;
- split, written `"P"`;
- win automatically, written `"W"`.

Your friend Alex has a strategy for choosing, which you will follow.
The *total* is the sum of the values of your two cards.

- With a pair of aces, always split.
- With a total of 21, called a *Blackjack*, win automatically if the dealer's card is not an ace, a ten, a jack, a queen or a king.
  If it is one of those, stand.
- With a total from 17 to 20, stand.
- With a total from 12 to 16, stand, unless the dealer's card is worth 7 or more, in which case hit.
- With a total of 11 or less, hit.

Complete the `firstTurn` function, which takes your two cards, `card1` and `card2`, and the dealer's card, `dealerCard`, each a `string`.
It returns the action, as a `string` of one letter.

```d
firstTurn("ace", "ace", "jack")   // => "P"
firstTurn("ace", "king", "ace")   // => "S"
firstTurn("five", "queen", "ace") // => "H"
```

[wiki-blackjack]: https://en.wikipedia.org/wiki/Blackjack
