module log_levels;

import std.algorithm.searching : startsWith;
import std.string : indexOf, strip;
import std.uni : toLower;

string logLevel(string line)
{
    return line[1 .. indexOf(line, "]")];
}

string message(string line)
{
    return strip(line[indexOf(line, ":") + 1 .. $]);
}

string reformat(string line)
{
    return message(line) ~ " (" ~ toLower(logLevel(line)) ~ ")";
}

string shortFormat(string line)
{
    return levelNumber(logLevel(line)) ~ ":" ~ message(line);
}

string longFormat(string shortLine)
{
    return "[" ~ levelName(shortLine) ~ "]: " ~ shortLine[2 .. $];
}

string levelNumber(string level)
{
    if (level == "INFO")
    {
        return "1";
    }
    else if (level == "WARNING")
    {
        return "2";
    }
    else
    {
        return "3";
    }
}

string levelName(string shortLine)
{
    if (startsWith(shortLine, "1"))
    {
        return "INFO";
    }
    else if (startsWith(shortLine, "2"))
    {
        return "WARNING";
    }
    else
    {
        return "ERROR";
    }
}
