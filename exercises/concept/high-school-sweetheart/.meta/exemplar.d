module high_school_sweetheart;

import std.array : replace;
import std.string : indexOf, strip;
import std.uni : toUpper;

string cleanUpName(string name)
{
    return name.replace("-", " ").strip;
}

string firstLetter(string name)
{
    string letter;

    foreach (dchar c; name.cleanUpName)
    {
        letter ~= c;
        break;
    }

    return letter;
}

string initial(string name)
{
    return name.firstLetter.toUpper ~ ".";
}

string initials(string fullName)
{
    immutable space = fullName.indexOf(" ");
    return fullName[0 .. space].initial ~ " " ~ fullName[space + 1 .. $].initial;
}

string couple(string fullName1, string fullName2)
{
    return "❤ " ~ fullName1.initials ~ "  +  " ~ fullName2.initials ~ " ❤";
}
