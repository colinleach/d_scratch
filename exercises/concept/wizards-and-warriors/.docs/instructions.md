# Instructions

In this exercise you are playing a role-playing game, "Wizards and Warriors".

The file declares the abstract class `Fighter`, which has a `name`, a constructor that takes it, and these methods:

- `string describe()`, which returns the name;
- `bool isVulnerable()`, which is abstract;
- `int damagePoints(Fighter target)`, which is abstract, and gives the damage that this fighter does to the target.

The two kinds of fighter are classes that are for you to write.
Until you have written each one, the tests stop with a message that starts `Please write the Warrior class, with its constructor and methods`.
The message also appears when a class leaves out one of the abstract methods, as it cannot then be made with `new`.

## 1. Create the Warrior class

Write the class `Warrior`, a subclass of `Fighter`, with a constructor that takes a `string`, the name.

- `describe` returns the description of the base class followed by `" the warrior"`.
- A warrior is never vulnerable.
- A warrior does 10 points of damage to a vulnerable target, and 6 to any other.

```d
Fighter brom = new Warrior("Brom");
brom.describe() // => "Brom the warrior"
```

## 2. Create the Wizard class

Write the class `Wizard`, a subclass of `Fighter`, with a constructor that takes a `string`, the name.

It has one more method, `void prepareSpell()`.

- `describe` returns the description of the base class followed by `" the wizard"`.
- A wizard is vulnerable until a spell is prepared.
- A wizard does 12 points of damage with a spell prepared, and 3 without one.

```d
Wizard merlin = new Wizard("Merlin");
merlin.isVulnerable() // => true
merlin.prepareSpell();
merlin.isVulnerable() // => false
```

## 3. Add up the damage

Complete the `totalDamage` function, which takes a `Fighter[]`, `attackers`, and a `Fighter`, `target`.
It returns, as an `int`, the damage that all the attackers do to the target.

```d
totalDamage([new Warrior("Brom"), new Wizard("Merlin")], new Warrior("Ogg")) // => 9
```

## 4. Prepare every wizard

Complete the `prepareAll` function, which takes a `Fighter[]`, `fighters`.
It prepares a spell for every wizard among them, and returns, as an `int`, the number of wizards.

```d
prepareAll([new Wizard("Merlin"), new Warrior("Brom")]) // => 1
```
