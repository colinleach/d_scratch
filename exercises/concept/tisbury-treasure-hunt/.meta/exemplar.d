module tisbury_treasure_hunt;

import std.format : format;
import std.typecons : Tuple;

// One line of Azara's list
alias Treasure = Tuple!(string, "name", string, "coordinate");

// A coordinate on Rui's list
alias Coordinate = Tuple!(char, "number", char, "letter");

// One line of Rui's list
alias Location = Tuple!(string, "name", Coordinate, "coordinate", string, "quadrant");

// A line of the combined list
alias Record = Tuple!(string, "coordinate", string, "location", string, "quadrant", string, "treasure");

string getCoordinate(Treasure treasure)
{
    return treasure.coordinate;
}

Coordinate convertCoordinate(string coordinate)
{
    return Coordinate(coordinate[0], coordinate[1]);
}

bool compareRecords(Treasure treasure, Location location)
{
    return convertCoordinate(treasure.coordinate) == location.coordinate;
}

Record createRecord(Treasure treasure, Location location)
{
    if (!compareRecords(treasure, location))
    {
        return Record.init;
    }

    return Record(treasure.coordinate, location.name, location.quadrant, treasure.name);
}

string describeRecord(Record record)
{
    return format("%s: %s (%s) hides the %s", record.expand);
}
