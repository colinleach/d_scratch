module blackjack;

int parseCard(string card)
{
    assert(false, "Please implement the parseCard function");
}

string firstTurn(string card1, string card2, string dealerCard)
{
    assert(false, "Please implement the firstTurn function");
}

unittest
{
    // Task 1: Calculate the value of a card

    // An ace
    assert(parseCard("ace") == 11);

    // A two
    assert(parseCard("two") == 2);

    // A three
    assert(parseCard("three") == 3);

    // A four
    assert(parseCard("four") == 4);

    // A five
    assert(parseCard("five") == 5);

    // A six
    assert(parseCard("six") == 6);

    // A seven
    assert(parseCard("seven") == 7);

    // An eight
    assert(parseCard("eight") == 8);

    // A nine
    assert(parseCard("nine") == 9);

    // A ten
    assert(parseCard("ten") == 10);

    // A jack
    assert(parseCard("jack") == 10);

    // A queen
    assert(parseCard("queen") == 10);

    // A king
    assert(parseCard("king") == 10);

    // Any other card
    assert(parseCard("joker") == 0);
}

unittest
{
    // Task 2: Decide what to do on the first turn

    // A pair of aces
    assert(firstTurn("ace", "ace", "ace") == "P");

    // A pair of jacks
    assert(firstTurn("jack", "jack", "ace") == "S");

    // A pair of twos
    assert(firstTurn("two", "two", "ace") == "H");

    // Blackjack, dealer has an ace
    assert(firstTurn("ace", "jack", "ace") == "S");

    // Blackjack, dealer has a queen
    assert(firstTurn("king", "ace", "queen") == "S");

    // Blackjack, dealer has a ten
    assert(firstTurn("ace", "queen", "ten") == "S");

    // Blackjack, dealer has a five
    assert(firstTurn("ace", "ten", "five") == "W");

    // Blackjack, dealer has a nine
    assert(firstTurn("ace", "king", "nine") == "W");

    // Total of 20
    assert(firstTurn("ten", "king", "ace") == "S");

    // Total of 17
    assert(firstTurn("seven", "king", "ace") == "S");

    // Total of 16, dealer has a six
    assert(firstTurn("ten", "six", "six") == "S");

    // Total of 16, dealer has a seven
    assert(firstTurn("ten", "six", "seven") == "H");

    // Total of 16, dealer has an ace
    assert(firstTurn("ten", "six", "ace") == "H");

    // Total of 12, dealer has a six
    assert(firstTurn("ten", "two", "six") == "S");

    // Total of 12, dealer has a seven
    assert(firstTurn("ten", "two", "seven") == "H");

    // Total of 12, dealer has a queen
    assert(firstTurn("ten", "two", "queen") == "H");

    // Total of 11
    assert(firstTurn("nine", "two", "five") == "H");

    // Total of 4
    assert(firstTurn("two", "two", "five") == "H");
}
