module ellens_alien_game;

class Alien
{
    // Add the fields and the constructor here

    int getHealth()
    {
        assert(false, "Please implement the getHealth function");
    }

    bool hit()
    {
        assert(false, "Please implement the hit function");
    }

    bool isAlive()
    {
        assert(false, "Please implement the isAlive function");
    }

    bool teleport(int x, int y)
    {
        assert(false, "Please implement the teleport function");
    }

    bool collisionDetection(Alien other)
    {
        assert(false, "Please implement the collisionDetection function");
    }
}

void hitAll(Alien[] aliens)
{
    assert(false, "Please implement the hitAll function");
}

unittest
{
    // Task 1: Create the Alien class

    static if (alienIsDeclared)
    {
        Alien alien = new Alien(2, -3);

        // The x coordinate
        assert(alien.xCoordinate == 2);

        // The y coordinate
        assert(alien.yCoordinate == -3);

        // A new alien has 3 health
        assert(alien.getHealth() == 3);

        // The health is private
        assert(__traits(getVisibility, Alien.health) == "private");

        Alien another = new Alien(7, 8);

        // Another alien
        assert(another.xCoordinate == 7 && another.yCoordinate == 8);
    }
    else
    {
        assert(false, "Please add the fields and the constructor of Alien");
    }
}

// These check for the fields and the constructor, which the tests use
enum alienIsDeclared = __traits(compiles, {
    Alien alien = new Alien(2, 0);
    int sum = alien.xCoordinate + alien.yCoordinate + alien.health;
});

unittest
{
    // Task 2: Hit an alien

    static if (alienIsDeclared)
    {
        Alien alien = new Alien(0, 0);

        // A hit succeeds
        assert(alien.hit());

        // It costs one health
        assert(alien.getHealth() == 2);

        alien.hit();
        alien.hit();

        // Three hits take all the health
        assert(alien.getHealth() == 0);

        alien.hit();

        // Health does not go below zero
        assert(alien.getHealth() == 0);

        // A hit succeeds even with no health left
        assert(alien.hit());
    }
}

unittest
{
    // Task 3: Check whether an alien is alive

    static if (alienIsDeclared)
    {
        Alien alien = new Alien(0, 0);

        // A new alien is alive
        assert(alien.isAlive());

        alien.hit();
        alien.hit();

        // One health is enough
        assert(alien.isAlive());

        alien.hit();

        // No health means not alive
        assert(!alien.isAlive());
    }
}

unittest
{
    // Task 4: Teleport an alien

    static if (alienIsDeclared)
    {
        Alien alien = new Alien(0, 0);

        // A teleport succeeds
        assert(alien.teleport(5, -4));

        // The new x coordinate
        assert(alien.xCoordinate == 5);

        // The new y coordinate
        assert(alien.yCoordinate == -4);

        // The health is unchanged
        assert(alien.getHealth() == 3);
    }
}

unittest
{
    // Task 5: Detect a collision

    static if (alienIsDeclared)
    {
        Alien first = new Alien(3, 6);
        Alien second = new Alien(-2, 12);

        // Different places
        assert(!first.collisionDetection(second));

        // Only x matches
        assert(!first.collisionDetection(new Alien(3, 0)));

        // Only y matches
        assert(!first.collisionDetection(new Alien(0, 6)));

        second.teleport(3, 6);

        // The same place
        assert(first.collisionDetection(second) && second.collisionDetection(first));

        Alien nobody;

        // There is no other alien
        assert(!first.collisionDetection(nobody));
    }
}

unittest
{
    // Task 6: Hit several aliens

    static if (alienIsDeclared)
    {
        Alien first = new Alien(0, 0);
        Alien second = new Alien(1, 1);
        hitAll([first, second]);

        // The first alien is hit
        assert(first.getHealth() == 2);

        // So is the second
        assert(second.getHealth() == 2);

        hitAll([first, first]);

        // The same alien twice is hit twice
        assert(first.getHealth() == 0);

        hitAll([]);

        // No aliens is harmless
        assert(second.getHealth() == 2);
    }
}
