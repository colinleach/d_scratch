module party_robot;

import std.conv : text;
import std.format : format;

string welcome(string name)
{
    return text("Welcome to my party, ", name, "!");
}

string happyBirthday(string name, int age)
{
    return format("Happy birthday %s! You are now %d years old!", name, age);
}

string assignTable(string name, int table, string neighbor, string direction, double distance)
{
    immutable directions = format("You have been assigned to table %03d. "
        ~ "Your table is %s, exactly %.1f meters from here.",
        table, direction, distance);
    return text(welcome(name), "\n", directions, "\nYou will be sitting next to ", neighbor, ".");
}

string placeCard(string name, int table)
{
    return format("| %-10s | %3d |", name, table);
}

string announceFund(string name, int amount)
{
    return format("%s's birthday fund has reached %,d coins!", name, amount);
}
