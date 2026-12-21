module wizards_and_warriors;

abstract class Fighter
{
    protected string name;

    this(string name)
    {
        this.name = name;
    }

    string describe()
    {
        return name;
    }

    abstract bool isVulnerable();

    abstract int damagePoints(Fighter target);
}

// Add the Warrior and Wizard classes here

int totalDamage(Fighter[] attackers, Fighter target)
{
    assert(false, "Please implement the totalDamage function");
}

int prepareAll(Fighter[] fighters)
{
    assert(false, "Please implement the prepareAll function");
}

unittest
{
    // Task 1: Create the Warrior class

    // A target that is vulnerable
    static class Dummy : Fighter
    {
        this()
        {
            super("Dummy");
        }

        override bool isVulnerable()
        {
            return true;
        }

        override int damagePoints(Fighter target)
        {
            return 0;
        }
    }

    static if (warriorIsDeclared)
    {
        Fighter brom = new Warrior("Brom");

        // A warrior's description
        assert(brom.describe() == "Brom the warrior");

        // A warrior is never vulnerable
        assert(!brom.isVulnerable());

        // Damage to a target that is not vulnerable
        assert(brom.damagePoints(new Warrior("Ogg")) == 6);

        // Damage to a vulnerable target
        assert(brom.damagePoints(new Dummy) == 10);
    }
    else
    {
        assert(false, "Please write the Warrior class, with its constructor and methods "
            ~ "(a class that leaves out an abstract method cannot be made with new)");
    }
}

// These check for the classes that you write, which the tests use
enum warriorIsDeclared = __traits(compiles, {
    Fighter fighter = new Warrior("Brom");
});

enum wizardIsDeclared = __traits(compiles, {
    Wizard wizard = new Wizard("Merlin");
    wizard.prepareSpell();
    Fighter fighter = wizard;
});

unittest
{
    // Task 2: Create the Wizard class

    static if (wizardIsDeclared)
    {
        Wizard merlin = new Wizard("Merlin");
        Fighter ogg = new Warrior("Ogg");

        // A wizard's description
        assert(merlin.describe() == "Merlin the wizard");

        // Vulnerable with no spell
        assert(merlin.isVulnerable());

        // Weak with no spell
        assert(merlin.damagePoints(ogg) == 3);

        // A warrior hits harder then
        assert(ogg.damagePoints(merlin) == 10);

        merlin.prepareSpell();

        // Safe with a spell ready
        assert(!merlin.isVulnerable());

        // Strong with a spell ready
        assert(merlin.damagePoints(ogg) == 12);

        // A vulnerable target makes no difference to a wizard
        assert(merlin.damagePoints(new Wizard("Morgan")) == 12);

        // A warrior hits less hard then
        assert(ogg.damagePoints(merlin) == 6);
    }
    else
    {
        assert(false, "Please write the Wizard class, with its constructor and methods "
            ~ "(a class that leaves out an abstract method cannot be made with new)");
    }
}

unittest
{
    // Task 3: Add up the damage

    static if (warriorIsDeclared && wizardIsDeclared)
    {
        Fighter[] band = [new Warrior("Brom"), new Wizard("Merlin")];
        Fighter target = new Warrior("Ogg");

        // Two attackers
        assert(totalDamage(band, target) == 9);

        // No attackers
        assert(totalDamage([], target) == 0);
    }
}

unittest
{
    // Task 4: Prepare every wizard

    static if (warriorIsDeclared && wizardIsDeclared)
    {
        Wizard merlin = new Wizard("Merlin");
        Wizard morgan = new Wizard("Morgan");
        Fighter[] band = [merlin, new Warrior("Brom"), morgan];

        // Two wizards are found
        assert(prepareAll(band) == 2);

        // The first has a spell ready
        assert(!merlin.isVulnerable());

        // So does the second
        assert(!morgan.isVulnerable());

        // A band with no wizard
        assert(prepareAll([new Warrior("Brom")]) == 0);
    }
}
