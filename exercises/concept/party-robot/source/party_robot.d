module party_robot;

string welcome(string name)
{
    assert(false, "Please implement the welcome function");
}

string happyBirthday(string name, int age)
{
    assert(false, "Please implement the happyBirthday function");
}

string assignTable(string name, int table, string neighbor, string direction, double distance)
{
    assert(false, "Please implement the assignTable function");
}

string placeCard(string name, int table)
{
    assert(false, "Please implement the placeCard function");
}

string announceFund(string name, int amount)
{
    assert(false, "Please implement the announceFund function");
}

unittest
{
    // Task 1: Welcome a guest

    // A guest
    assert(welcome("Christiane") == "Welcome to my party, Christiane!");

    // A name with a space
    assert(welcome("Mary Ann") == "Welcome to my party, Mary Ann!");

    // A percent sign in a name
    assert(welcome("100%") == "Welcome to my party, 100%!");
}

unittest
{
    // Task 2: Wish a happy birthday

    // A birthday
    assert(happyBirthday("Frank", 58) == "Happy birthday Frank! You are now 58 years old!");

    // A child
    assert(happyBirthday("Ada", 7) == "Happy birthday Ada! You are now 7 years old!");
}

unittest
{
    // Task 3: Give directions

    // A table with two digits
    assert(assignTable("Christiane", 27, "Frank", "on the left", 23.7834298)
        == "Welcome to my party, Christiane!\n"
        ~ "You have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here.\n"
        ~ "You will be sitting next to Frank.");

    // A table with one digit, a whole distance
    assert(assignTable("Ada", 3, "Alan", "straight ahead", 5.0)
        == "Welcome to my party, Ada!\n"
        ~ "You have been assigned to table 003. Your table is straight ahead, exactly 5.0 meters from here.\n"
        ~ "You will be sitting next to Alan.");

    // A table with three digits, rounding down
    assert(assignTable("Jo", 456, "Sam", "by the door", 0.04)
        == "Welcome to my party, Jo!\n"
        ~ "You have been assigned to table 456. Your table is by the door, exactly 0.0 meters from here.\n"
        ~ "You will be sitting next to Sam.");
}

unittest
{
    // Task 4: Make a place card

    // A short name
    assert(placeCard("Frank", 7) == "| Frank      |   7 |");

    // A longer name
    assert(placeCard("Christiane", 27) == "| Christiane |  27 |");

    // A name wider than its column
    assert(placeCard("Bartholomew", 123) == "| Bartholomew | 123 |");
}

unittest
{
    // Task 5: Announce the birthday fund

    // Thousands are grouped
    assert(announceFund("Frank", 1234567) == "Frank's birthday fund has reached 1,234,567 coins!");

    // Exactly one thousand
    assert(announceFund("Ada", 1000) == "Ada's birthday fund has reached 1,000 coins!");

    // A small amount has no comma
    assert(announceFund("Jo", 999) == "Jo's birthday fund has reached 999 coins!");
}
