module wizards_and_warriors_2;

struct Character
{
    string name;
    string calling;
    int hitPoints = 100;

    void heal()
    {
        hitPoints = 100;
    }

    void heal(int points)
    {
        hitPoints += points;

        if (hitPoints > 100)
        {
            hitPoints = 100;
        }
    }
}

struct Destination
{
    string name;
    string landmark;
}

enum TravelMethod
{
    walking,
    horseback,
}

string describe(Character character)
{
    immutable start = "You are " ~ character.name ~ ", a " ~ character.calling;

    if (character.hitPoints < 20)
    {
        return start ~ ", and you are badly hurt.";
    }

    return start ~ ", and you are in good health.";
}

string describe(Destination destination)
{
    return "You have arrived at " ~ destination.name ~ ", known for its " ~ destination.landmark ~ ".";
}

string describe(TravelMethod method)
{
    final switch (method)
    {
        case TravelMethod.walking:
            return "You travel on foot.";
        case TravelMethod.horseback:
            return "You travel on horseback.";
    }
}

string describe(Character character, Destination destination, TravelMethod method)
{
    return describe(character) ~ " " ~ describe(method) ~ " " ~ describe(destination);
}

string describe(Character character, Destination destination)
{
    return describe(character, destination, TravelMethod.walking);
}
