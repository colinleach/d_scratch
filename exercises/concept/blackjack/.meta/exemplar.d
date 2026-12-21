module blackjack;

int parseCard(string card)
{
    switch (card)
    {
        case "ace":
            return 11;
        case "two":
            return 2;
        case "three":
            return 3;
        case "four":
            return 4;
        case "five":
            return 5;
        case "six":
            return 6;
        case "seven":
            return 7;
        case "eight":
            return 8;
        case "nine":
            return 9;
        case "ten":
        case "jack":
        case "queen":
        case "king":
            return 10;
        default:
            return 0;
    }
}

string firstTurn(string card1, string card2, string dealerCard)
{
    immutable dealer = parseCard(dealerCard);

    switch (parseCard(card1) + parseCard(card2))
    {
        case 22: // only a pair of aces
            return "P";
        case 21:
            return dealer >= 10 ? "S" : "W";
        case 17: .. case 20:
            return "S";
        case 12: .. case 16:
            return dealer >= 7 ? "H" : "S";
        default:
            return "H";
    }
}
