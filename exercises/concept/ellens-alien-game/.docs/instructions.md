# Instructions

Ellen is making a game in which the player fights aliens, and has asked you to program the aliens.

The file declares the class `Alien` with the headers of its methods, and the header of the function `hitAll`.
The fields and the constructor of `Alien` are for you to write.
Until you have written them, the tests stop with the message `Please add the fields and the constructor of Alien`.

## 1. Create the Alien class

Give the class `Alien` these fields, all of type `int`:

- `xCoordinate` and `yCoordinate`, where the alien is;
- `health`, a `private` field, which is 3 for a new alien.

Write a constructor that takes the two coordinates, `x` and then `y`.
Then complete the `getHealth` method, which returns the health.

```d
Alien alien = new Alien(2, 0);
alien.xCoordinate // => 2
alien.getHealth() // => 3
```

## 2. Hit an alien

Complete the `hit` method, which takes 1 from the health, but never takes it below 0.
It returns `true`: later, Ellen may add shields that stop a hit.

```d
alien.hit()       // => true
alien.getHealth() // => 2
```

## 3. Check whether an alien is alive

Complete the `isAlive` method, which returns `true` while the health is above 0.

```d
alien.isAlive() // => true
```

## 4. Teleport an alien

Complete the `teleport` method, which takes two `int` values, `x` and `y`, and moves the alien there.
It returns `true`.

```d
alien.teleport(5, -4) // => true
alien.xCoordinate     // => 5
```

## 5. Detect a collision

Complete the `collisionDetection` method, which takes an `Alien`, `other`.
It returns `true` if the two aliens are at the same place, and `false` otherwise.
If `other` is `null`, there is no collision.
Using a `null` reference crashes the tests, and the message is then only `Program exited with code -11`, with no line number.

```d
new Alien(3, 6).collisionDetection(new Alien(3, 6)) // => true
```

## 6. Hit several aliens

Complete the `hitAll` function, which is not a method.
It takes an `Alien[]`, `aliens`, hits each of them once, and returns nothing.

```d
Alien first = new Alien(0, 0);
hitAll([first]);
first.getHealth() // => 2
```
