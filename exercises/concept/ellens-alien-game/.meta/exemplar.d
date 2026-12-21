module ellens_alien_game;

class Alien
{
    int xCoordinate;
    int yCoordinate;
    private int health = 3;

    this(int x, int y)
    {
        xCoordinate = x;
        yCoordinate = y;
    }

    int getHealth()
    {
        return health;
    }

    bool hit()
    {
        if (health > 0)
        {
            health--;
        }

        return true;
    }

    bool isAlive()
    {
        return health > 0;
    }

    bool teleport(int x, int y)
    {
        xCoordinate = x;
        yCoordinate = y;

        return true;
    }

    bool collisionDetection(Alien other)
    {
        if (other is null)
        {
            return false;
        }

        return xCoordinate == other.xCoordinate && yCoordinate == other.yCoordinate;
    }
}

void hitAll(Alien[] aliens)
{
    foreach (alien; aliens)
    {
        alien.hit();
    }
}
