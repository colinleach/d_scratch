module wizards_and_warriors_2;

struct Character
{
    string name;
    string calling;
    int hitPoints = 100;

    // Add the heal methods here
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

unittest
{
    // Task 1: Describe a character

    static if (__traits(compiles, {
        Character c;
        string s = describe(c);
    }))
    {
        Character merlin = Character("Merlin", "wizard");

        // A healthy character
        assert(describe(merlin) == "You are Merlin, a wizard, and you are in good health.");

        Character brom = Character("Brom", "warrior", 20);

        // Twenty hit points is still good health
        assert(describe(brom) == "You are Brom, a warrior, and you are in good health.");

        brom.hitPoints = 19;

        // Below twenty is badly hurt
        assert(describe(brom) == "You are Brom, a warrior, and you are badly hurt.");
    }
    else
    {
        assert(false, "Please write a describe function that takes a Character and returns a string");
    }
}

unittest
{
    // Task 2: Describe a destination

    static if (__traits(compiles, {
        Destination d;
        string s = describe(d);
    }))
    {
        Destination muros = Destination("Muros", "walls");

        // A town
        assert(describe(muros) == "You have arrived at Muros, known for its walls.");

        Destination keld = Destination("Keld", "old bridge");

        // Another town
        assert(describe(keld) == "You have arrived at Keld, known for its old bridge.");
    }
    else
    {
        assert(false, "Please write a describe function that takes a Destination and returns a string");
    }
}

unittest
{
    // Task 3: Describe the travel method

    static if (__traits(compiles, {
        TravelMethod m;
        string s = describe(m);
    }))
    {
        // Walking
        assert(describe(TravelMethod.walking) == "You travel on foot.");

        // Riding
        assert(describe(TravelMethod.horseback) == "You travel on horseback.");
    }
    else
    {
        assert(false, "Please write a describe function that takes a TravelMethod and returns a string");
    }
}

unittest
{
    // Task 4: Describe a journey

    static if (__traits(compiles, {
        Character c;
        Destination d;
        string s = describe(c, d, TravelMethod.walking);
    }))
    {
        Character merlin = Character("Merlin", "wizard");
        Destination muros = Destination("Muros", "walls");

        // A journey on horseback
        assert(describe(merlin, muros, TravelMethod.horseback)
            == "You are Merlin, a wizard, and you are in good health. "
            ~ "You travel on horseback. You have arrived at Muros, known for its walls.");

        // A journey on foot
        assert(describe(merlin, muros, TravelMethod.walking)
            == "You are Merlin, a wizard, and you are in good health. "
            ~ "You travel on foot. You have arrived at Muros, known for its walls.");
    }
    else
    {
        assert(false, "Please write a describe function that takes a Character, "
            ~ "a Destination and a TravelMethod, and returns a string");
    }
}

unittest
{
    // Task 5: Make walking the usual way

    static if (__traits(compiles, {
        Character c;
        Destination d;
        string s = describe(c, d);
    }))
    {
        Character merlin = Character("Merlin", "wizard");
        Destination muros = Destination("Muros", "walls");

        // No travel method means walking
        assert(describe(merlin, muros)
            == "You are Merlin, a wizard, and you are in good health. "
            ~ "You travel on foot. You have arrived at Muros, known for its walls.");

        merlin.hitPoints = 5;

        // The character's health is still described
        assert(describe(merlin, muros)
            == "You are Merlin, a wizard, and you are badly hurt. "
            ~ "You travel on foot. You have arrived at Muros, known for its walls.");
    }
    else
    {
        assert(false, "Please write a describe function that takes a Character "
            ~ "and a Destination, and returns a string");
    }
}

unittest
{
    // Task 6: Heal a character

    static if (__traits(compiles, {
        Character c;
        c.heal();
        c.heal(1);
    }))
    {
        Character brom = Character("Brom", "warrior", 10);
        brom.heal(30);

        // Healing adds hit points
        assert(brom.hitPoints == 40);

        brom.heal(60);

        // Healing can reach full health
        assert(brom.hitPoints == 100);

        brom.hitPoints = 90;
        brom.heal(30);

        // Hit points do not pass 100
        assert(brom.hitPoints == 100);

        brom.hitPoints = 3;
        brom.heal();

        // A full rest restores everything
        assert(brom.hitPoints == 100);
    }
    else
    {
        assert(false, "Please add two heal methods to Character, one with no parameters and one with an int");
    }
}
