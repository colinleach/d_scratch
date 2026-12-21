# Instructions

An eccentric programmer has taken a job to build a party robot.
The robot greets the guests, and helps them to their seats.
Your task is to write the messages that it shows.

## 1. Welcome a guest

Complete the `welcome` function, which takes a `string`, `name`, and returns a `string`, the welcome message.

```d
welcome("Christiane") // => "Welcome to my party, Christiane!"
```

## 2. Wish a happy birthday

Complete the `happyBirthday` function, which takes a `string`, `name`, and an `int`, `age`, and returns a `string`.

```d
happyBirthday("Frank", 58) // => "Happy birthday Frank! You are now 58 years old!"
```

## 3. Give directions

Complete the `assignTable` function, which takes these parameters, and returns a `string`:

- `name`, a `string`, the guest;
- `table`, an `int`, the table number, from 1 to 999;
- `neighbor`, a `string`, who sits next to the guest;
- `direction`, a `string`, where the table is;
- `distance`, a `double`, how far away the table is, in meters.

The message has three lines, separated by `\n`, with no `\n` at the end.
The first line is the welcome from task 1.
The table number always has three digits, with zeros in front if needed, and the distance always has one digit after the decimal point.

```d
assignTable("Christiane", 27, "Frank", "on the left", 23.7834298)
// => "Welcome to my party, Christiane!\nYou have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here.\nYou will be sitting next to Frank."
```

## 4. Make a place card

Complete the `placeCard` function, which takes a `string`, `name`, and an `int`, `table`, and returns a `string`, the card to stand at the guest's place.

The card shows the name, then the table number, between `|` characters, with one space on each side of each.
The name is padded on the right to 10 characters, and the number is padded on the left to 3 characters.
A longer name is shown in full.

```d
placeCard("Frank", 7) // => "| Frank      |   7 |"
```

## 5. Announce the birthday fund

The guests are collecting coins for a present.

Complete the `announceFund` function, which takes a `string`, `name`, and an `int`, `amount`, and returns a `string`.
The digits of the amount are grouped in threes, with commas.

```d
announceFund("Frank", 1234567) // => "Frank's birthday fund has reached 1,234,567 coins!"
```
