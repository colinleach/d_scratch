module elyses_enchantments;

int getItem(int[] stack, int position)
{
    assert(false, "Please implement the getItem function");
}

int[] setItem(int[] stack, int position, int replacementCard)
{
    assert(false, "Please implement the setItem function");
}

int[] insertItemAtTop(int[] stack, int newCard)
{
    assert(false, "Please implement the insertItemAtTop function");
}

int[] removeItem(int[] stack, int position)
{
    assert(false, "Please implement the removeItem function");
}

int[] removeItemFromTop(int[] stack)
{
    assert(false, "Please implement the removeItemFromTop function");
}

int[] insertItemAtBottom(int[] stack, int newCard)
{
    assert(false, "Please implement the insertItemAtBottom function");
}

int[] removeItemAtBottom(int[] stack)
{
    assert(false, "Please implement the removeItemAtBottom function");
}

bool checkSizeOfStack(int[] stack, int stackSize)
{
    assert(false, "Please implement the checkSizeOfStack function");
}

unittest
{
    // Task 1: Retrieve a card from a stack

    // A card in the middle
    assert(getItem([1, 2, 4, 1], 2) == 4);

    // The bottom card
    assert(getItem([5, 9, 7], 0) == 5);

    // The top card
    assert(getItem([5, 9, 7], 2) == 7);
}

unittest
{
    // Task 2: Exchange a card in the stack

    // A card in the middle
    assert(setItem([1, 2, 4, 1], 2, 6) == [1, 2, 6, 1]);

    // The bottom card
    assert(setItem([5, 9, 7], 0, 1) == [1, 9, 7]);

    // The top card
    assert(setItem([5, 9, 7], 2, 1) == [5, 9, 1]);

    // The stack that was given is unchanged
    int[] original = [1, 2, 3];
    setItem(original, 1, 8);
    assert(original == [1, 2, 3]);
}

unittest
{
    // Task 3: Insert a card at the top of the stack

    // Several cards
    assert(insertItemAtTop([5, 9, 7, 1], 8) == [5, 9, 7, 1, 8]);

    // An empty stack
    assert(insertItemAtTop([], 3) == [3]);
}

unittest
{
    // Task 4: Remove a card from the stack

    // A card in the middle
    assert(removeItem([3, 2, 6, 4, 8], 2) == [3, 2, 4, 8]);

    // The bottom card
    assert(removeItem([3, 2, 6], 0) == [2, 6]);

    // The top card
    assert(removeItem([3, 2, 6], 2) == [3, 2]);

    // The stack that was given is unchanged
    int[] original = [3, 2, 6, 4];
    removeItem(original, 1);
    assert(original == [3, 2, 6, 4]);
}

unittest
{
    // Task 5: Remove the top card from the stack

    // Several cards
    assert(removeItemFromTop([3, 2, 6, 4, 8]) == [3, 2, 6, 4]);

    // A single card
    assert(removeItemFromTop([7]) == []);
}

unittest
{
    // Task 6: Insert a card at the bottom of the stack

    // Several cards
    assert(insertItemAtBottom([5, 9, 7, 1], 8) == [8, 5, 9, 7, 1]);

    // An empty stack
    assert(insertItemAtBottom([], 3) == [3]);
}

unittest
{
    // Task 7: Remove a card from the bottom of the stack

    // Several cards
    assert(removeItemAtBottom([8, 5, 9, 7, 1]) == [5, 9, 7, 1]);

    // A single card
    assert(removeItemAtBottom([7]) == []);

    // The stack that was given is unchanged
    int[] original = [8, 5, 9];
    removeItemAtBottom(original);
    assert(original == [8, 5, 9]);
}

unittest
{
    // Task 8: Check the size of the stack

    // The stack is larger
    assert(!checkSizeOfStack([3, 2, 6, 4, 8], 4));

    // The size matches
    assert(checkSizeOfStack([3, 2, 6, 4], 4));

    // The stack is smaller
    assert(!checkSizeOfStack([3, 2], 4));

    // An empty stack
    assert(checkSizeOfStack([], 0));
}
