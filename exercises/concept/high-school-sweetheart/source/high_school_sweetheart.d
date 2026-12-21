module high_school_sweetheart;

string cleanUpName(string name)
{
    assert(false, "Please implement the cleanUpName function");
}

string firstLetter(string name)
{
    assert(false, "Please implement the firstLetter function");
}

string initial(string name)
{
    assert(false, "Please implement the initial function");
}

string initials(string fullName)
{
    assert(false, "Please implement the initials function");
}

string couple(string fullName1, string fullName2)
{
    assert(false, "Please implement the couple function");
}

unittest
{
    // Task 1: Clean up a name

    // A hyphen becomes a space
    assert(cleanUpName("Jane-Ann") == "Jane Ann");

    // Several hyphens
    assert(cleanUpName("Emily-Jane-Rose") == "Emily Jane Rose");

    // Spaces at both ends are removed
    assert(cleanUpName("  Robert  ") == "Robert");

    // A hyphen at the start
    assert(cleanUpName("-Sam") == "Sam");
}

unittest
{
    // Task 2: Get the first letter of a name

    // A simple name
    assert("Jane".firstLetter == "J");

    // The letter keeps its case
    assert("robert".firstLetter == "r");

    // Spaces and hyphens at the start are skipped
    assert(" -max".firstLetter == "m");

    // A letter with an accent
    assert("Élise".firstLetter == "É");
}

unittest
{
    // Task 3: Format the first letter as an initial

    // A capital letter
    assert("Robert".initial == "R.");

    // A small letter becomes a capital
    assert("  miller".initial == "M.");

    // A small letter with an accent
    assert("émile".initial == "É.");
}

unittest
{
    // Task 4: Get the initials of a full name

    // A first name and a last name
    assert("Lance Green".initials == "L. G.");

    // Small letters
    assert("ada lovelace".initials == "A. L.");

    // Accented letters
    assert("Émile Østby".initials == "É. Ø.");
}

unittest
{
    // Task 5: Put the initials inside the hearts

    // Two people
    assert(couple("Blake Miller", "Riley Lewis") == "❤ B. M.  +  R. L. ❤");

    // Small letters
    assert(couple("jo smith", "sam jones") == "❤ J. S.  +  S. J. ❤");
}
