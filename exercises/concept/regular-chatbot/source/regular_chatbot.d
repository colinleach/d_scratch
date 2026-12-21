module regular_chatbot;

bool isValidCommand(string message)
{
    assert(false, "Please implement the isValidCommand function");
}

string removeEmoji(string message)
{
    assert(false, "Please implement the removeEmoji function");
}

string checkPhoneNumber(string number)
{
    assert(false, "Please implement the checkPhoneNumber function");
}

string[] getURLs(string message)
{
    assert(false, "Please implement the getURLs function");
}

string niceToMeetYou(string fullName)
{
    assert(false, "Please implement the niceToMeetYou function");
}

unittest
{
    // Task 1: Recognize a command

    // The name comes first
    assert(isValidCommand("Chatbot, play a song from the 80's."));

    // Capitals do not matter
    assert(isValidCommand("CHATBOT, do you have a solution?"));

    // The name comes later
    assert(!isValidCommand("Hey Chatbot, where is the pharmacy?"));

    // No name at all
    assert(!isValidCommand("Play a song"));
}

unittest
{
    // Task 2: Remove the emoji codes

    // One emoji
    assert(removeEmoji("I love games emoji3465 so much")
        == "I love games  so much");

    // Several emoji
    assert(removeEmoji("emoji1Hi emoji22there emoji333")
        == "Hi there ");

    // No emoji
    assert(removeEmoji("No emoji here")
        == "No emoji here");
}

unittest
{
    // Task 3: Check a phone number

    // A good number
    assert(checkPhoneNumber("(+34) 659-771-594")
        == "Thanks! You can now download me to your phone.");

    // No country code
    assert(checkPhoneNumber("659-771-594")
        == "Oops, it seems like I can't reach out to 659-771-594");

    // Too many digits
    assert(checkPhoneNumber("(+34) 659-771-5949")
        == "Oops, it seems like I can't reach out to (+34) 659-771-5949");

    // Text before the number
    assert(checkPhoneNumber("at (+34) 659-771-594")
        == "Oops, it seems like I can't reach out to at (+34) 659-771-594");

    // Letters instead of digits
    assert(checkPhoneNumber("(+ab) 659-771-594")
        == "Oops, it seems like I can't reach out to (+ab) 659-771-594");
}

unittest
{
    // Task 4: Find the web addresses

    // One address
    assert(getURLs("I learned a lot from exercism.org") == ["exercism.org"]);

    // Two addresses
    assert(getURLs("Try dlang.org and forum.dlang.org today")
        == ["dlang.org", "forum.dlang.org"]);

    // A full stop ends the sentence
    assert(getURLs("Go to example.com.") == ["example.com"]);

    // Digits and underscores
    assert(getURLs("See my_site.route66.org") == ["my_site.route66.org"]);

    // No address
    assert(getURLs("I do not know. Sorry.").length == 0);
}

unittest
{
    // Task 5: Greet the user

    // A surname, then a first name
    assert(niceToMeetYou("Smith, John")
        == "Nice to meet you, John Smith");

    // Another name
    assert(niceToMeetYou("Lovelace, Ada")
        == "Nice to meet you, Ada Lovelace");
}
