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

class Warrior : Fighter
{
    this(string name)
    {
        super(name);
    }

    override string describe()
    {
        return super.describe() ~ " the warrior";
    }

    override bool isVulnerable()
    {
        return false;
    }

    override int damagePoints(Fighter target)
    {
        return target.isVulnerable() ? 10 : 6;
    }
}

class Wizard : Fighter
{
    private bool spellPrepared;

    this(string name)
    {
        super(name);
    }

    void prepareSpell()
    {
        spellPrepared = true;
    }

    override string describe()
    {
        return super.describe() ~ " the wizard";
    }

    override bool isVulnerable()
    {
        return !spellPrepared;
    }

    override int damagePoints(Fighter target)
    {
        return spellPrepared ? 12 : 3;
    }
}

int totalDamage(Fighter[] attackers, Fighter target)
{
    int total = 0;

    foreach (attacker; attackers)
    {
        total += attacker.damagePoints(target);
    }

    return total;
}

int prepareAll(Fighter[] fighters)
{
    int count = 0;

    foreach (fighter; fighters)
    {
        if (auto wizard = cast(Wizard) fighter)
        {
            wizard.prepareSpell();
            count++;
        }
    }

    return count;
}
