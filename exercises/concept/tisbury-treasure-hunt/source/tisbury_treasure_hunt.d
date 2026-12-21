module tisbury_treasure_hunt;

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
    assert(false, "Please implement the getCoordinate function");
}

Coordinate convertCoordinate(string coordinate)
{
    assert(false, "Please implement the convertCoordinate function");
}

bool compareRecords(Treasure treasure, Location location)
{
    assert(false, "Please implement the compareRecords function");
}

Record createRecord(Treasure treasure, Location location)
{
    assert(false, "Please implement the createRecord function");
}

string describeRecord(Record record)
{
    assert(false, "Please implement the describeRecord function");
}

unittest
{
    // Task 1: Extract a coordinate

    // A treasure's coordinate
    assert(getCoordinate(Treasure("Scrimshaw Whale's Tooth", "2A")) == "2A");

    // Another treasure
    assert(getCoordinate(Treasure("Brass Spyglass", "4B")) == "4B");
}

unittest
{
    // Task 2: Convert a coordinate

    // The number comes first
    assert(convertCoordinate("2A").number == '2');

    // The letter comes second
    assert(convertCoordinate("2A").letter == 'A');

    // The whole coordinate
    assert(convertCoordinate("7F") == Coordinate('7', 'F'));
}

unittest
{
    // Task 3: Match coordinates

    immutable spyglass = Treasure("Brass Spyglass", "4B");
    immutable lighthouse = Location("Abandoned Lighthouse", Coordinate('4', 'B'), "Blue");
    immutable cottages = Location("Seaside Cottages", Coordinate('1', 'C'), "Blue");

    // The same coordinate
    assert(compareRecords(spyglass, lighthouse));

    // A different coordinate
    assert(!compareRecords(spyglass, cottages));

    immutable fishnet = Treasure("Fishnet Float", "4C");

    // Only the number matches
    assert(!compareRecords(fishnet, lighthouse));

    // Only the letter matches
    assert(!compareRecords(fishnet, cottages));
}

unittest
{
    // Task 4: Combine matched records

    immutable spyglass = Treasure("Brass Spyglass", "4B");
    immutable lighthouse = Location("Abandoned Lighthouse", Coordinate('4', 'B'), "Blue");
    immutable cottages = Location("Seaside Cottages", Coordinate('1', 'C'), "Blue");
    immutable found = createRecord(spyglass, lighthouse);

    // The coordinate
    assert(found.coordinate == "4B");

    // The location
    assert(found.location == "Abandoned Lighthouse");

    // The quadrant
    assert(found.quadrant == "Blue");

    // The treasure
    assert(found.treasure == "Brass Spyglass");

    // No match gives an empty record
    assert(createRecord(spyglass, cottages) == Record.init);
}

unittest
{
    // Task 5: Describe a record

    // A description
    assert(describeRecord(Record("4B", "Abandoned Lighthouse", "Blue", "Brass Spyglass"))
        == "4B: Abandoned Lighthouse (Blue) hides the Brass Spyglass");

    // Another description
    assert(describeRecord(Record("8A", "Harbor Office", "Purple", "Model Ship"))
        == "8A: Harbor Office (Purple) hides the Model Ship");
}
