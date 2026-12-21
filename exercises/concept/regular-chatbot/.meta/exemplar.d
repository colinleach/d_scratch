module regular_chatbot;

import std.regex;

bool isValidCommand(string message)
{
    return !matchFirst(message, regex("^chatbot", "i")).empty;
}

string removeEmoji(string message)
{
    return replaceAll(message, regex(r"emoji\d+"), "");
}

string checkPhoneNumber(string number)
{
    if (matchFirst(number, regex(r"^\(\+\d{2}\) \d{3}-\d{3}-\d{3}$")).empty)
    {
        return "Oops, it seems like I can't reach out to " ~ number;
    }

    return "Thanks! You can now download me to your phone.";
}

string[] getURLs(string message)
{
    string[] addresses;

    foreach (found; matchAll(message, regex(r"(\w+\.)+\w+")))
    {
        addresses ~= found.hit;
    }

    return addresses;
}

string niceToMeetYou(string fullName)
{
    return "Nice to meet you, " ~ replaceAll(fullName, regex(r"(\w+), (\w+)"), "$2 $1");
}
