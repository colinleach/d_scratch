# Instructions

In this exercise you are the Game Master of a role-playing game, "Wizards and Warriors", which you are playing with your friends.
Your job is to describe the game world to the players.

The file declares the structs `Character` and `Destination`, and the enum `TravelMethod`.
The functions are for you to declare as well as to write, and most of them share the name `describe`.
The tests check for each one with `static if`, and stop with a message such as `Please write a describe function that takes a Destination and returns a string` while it is missing.

## 1. Describe a character

Write a `describe` function that takes a `Character`, and returns a `string`.
A character with fewer than 20 hit points is badly hurt, and any other is in good health.
The description is `"You are <name>, a <calling>, and you are in good health."` or `"You are <name>, a <calling>, and you are badly hurt."`.

```d
describe(Character("Merlin", "wizard"))
// => "You are Merlin, a wizard, and you are in good health."
describe(Character("Brom", "warrior", 5))
// => "You are Brom, a warrior, and you are badly hurt."
```

## 2. Describe a destination

Write a `describe` function that takes a `Destination`, and returns a `string` of the form `"You have arrived at <name>, known for its <landmark>."`.

```d
describe(Destination("Muros", "walls"))
// => "You have arrived at Muros, known for its walls."
```

## 3. Describe the travel method

Write a `describe` function that takes a `TravelMethod`, and returns a `string`:

| Travel method            | Description                  |
| ------------------------ | ---------------------------- |
| `TravelMethod.walking`   | `"You travel on foot."`      |
| `TravelMethod.horseback` | `"You travel on horseback."` |

```d
describe(TravelMethod.horseback) // => "You travel on horseback."
```

## 4. Describe a journey

Write a `describe` function that takes a `Character`, a `Destination` and a `TravelMethod`, in that order, and returns a `string`.
It is the descriptions of the character, the travel method and the destination, in that order, with one space between them.

```d
describe(Character("Merlin", "wizard"), Destination("Muros", "walls"), TravelMethod.horseback)
// => "You are Merlin, a wizard, and you are in good health. You travel on horseback. You have arrived at Muros, known for its walls."
```

## 5. Make walking the usual way

Most characters walk, so players often do not say how they travel.

Make `describe` work with only a `Character` and a `Destination`, and describe a journey on foot.

```d
describe(Character("Merlin", "wizard"), Destination("Muros", "walls"))
// => "You are Merlin, a wizard, and you are in good health. You travel on foot. You have arrived at Muros, known for its walls."
```

## 6. Heal a character

Add two member functions to `Character`, both named `heal`, which return nothing:

- with no parameters, `heal` restores the hit points to 100;
- with one `int` parameter, `points`, it adds that many hit points, but never goes above 100.

```d
Character brom = Character("Brom", "warrior", 10);
brom.heal(30);
brom.hitPoints // => 40
brom.heal();
brom.hitPoints // => 100
```
