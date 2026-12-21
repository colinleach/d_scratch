module squeaky_clean;

import std.ascii : isDigit;
import std.uni : isUpper, isWhite, toLower;

dchar replaceHyphen(dchar c)
{
    return c == '-' ? '_' : c;
}

bool shouldOmit(dchar c)
{
    return isWhite(c) || isDigit(c);
}

string toKebabCase(dchar c)
{
    string result;

    if (isUpper(c))
    {
        result ~= '-';
        result ~= toLower(c);
    }
    else
    {
        result ~= c;
    }

    return result;
}

bool isGreekLower(dchar c)
{
    return c >= 'α' && c <= 'ω';
}

string clean(string identifier)
{
    string result;

    foreach (dchar c; identifier)
    {
        if (shouldOmit(c))
        {
            continue;
        }

        if (isGreekLower(c))
        {
            result ~= '?';
        }
        else
        {
            result ~= toKebabCase(replaceHyphen(c));
        }
    }

    return result;
}
