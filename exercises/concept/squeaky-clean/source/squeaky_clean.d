module squeaky_clean;

dchar replaceHyphen(dchar c)
{
    assert(false, "Please implement the replaceHyphen function");
}

bool shouldOmit(dchar c)
{
    assert(false, "Please implement the shouldOmit function");
}

string toKebabCase(dchar c)
{
    assert(false, "Please implement the toKebabCase function");
}

bool isGreekLower(dchar c)
{
    assert(false, "Please implement the isGreekLower function");
}

string clean(string identifier)
{
    assert(false, "Please implement the clean function");
}

unittest
{
    // Task 1: Replace hyphens with underscores

    // A hyphen
    assert(replaceHyphen('-') == '_');

    // A letter is unchanged
    assert(replaceHyphen('a') == 'a');

    // An underscore is unchanged
    assert(replaceHyphen('_') == '_');

    // An emoji is unchanged
    assert(replaceHyphen('😀') == '😀');
}

unittest
{
    // Task 2: Find the characters to omit

    // A space
    assert(shouldOmit(' '));

    // A tab
    assert(shouldOmit('\t'));

    // A digit
    assert(shouldOmit('7'));

    // The digit zero
    assert(shouldOmit('0'));

    // A letter
    assert(!shouldOmit('a'));

    // A hyphen
    assert(!shouldOmit('-'));

    // A Greek letter
    assert(!shouldOmit('β'));
}

unittest
{
    // Task 3: Convert camelCase to kebab-case

    // A capital letter
    assert(toKebabCase('D') == "-d");

    // A Greek capital letter
    assert(toKebabCase('Γ') == "-γ");

    // A small letter
    assert(toKebabCase('d') == "d");

    // An underscore
    assert(toKebabCase('_') == "_");

    // An emoji
    assert(toKebabCase('😀') == "😀");
}

unittest
{
    // Task 4: Find the Greek lower case letters

    // The first letter, alpha
    assert(isGreekLower('α'));

    // A letter in the middle
    assert(isGreekLower('β'));

    // The last letter, omega
    assert(isGreekLower('ω'));

    // A Greek capital letter
    assert(!isGreekLower('Ω'));

    // An English letter
    assert(!isGreekLower('a'));

    // A small letter with an accent
    assert(!isGreekLower('é'));
}

unittest
{
    // Task 5: Clean an identifier

    // An empty identifier
    assert(clean("") == "");

    // A clean identifier
    assert(clean("my_id") == "my_id");

    // A hyphen
    assert(clean("my-id") == "my_id");

    // White space
    assert(clean("   my   id  ") == "myid");

    // Digits
    assert(clean("a1b2") == "ab");

    // A capital letter
    assert(clean("camelCase") == "camel-case");

    // Greek letters
    assert(clean("xαω") == "x??");

    // A Greek capital letter
    assert(clean("aΩ") == "a-ω");

    // Characters with accents
    assert(clean("àḃç") == "àḃç");

    // All the rules together
    assert(clean("  a2b Cd-ω😀  ") == "ab-cd_?😀");
}
