module elyses_enchantments;

int getItem(int[] stack, int position)
{
    return stack[position];
}

int[] setItem(int[] stack, int position, int replacementCard)
{
    int[] result = stack.dup;
    result[position] = replacementCard;
    return result;
}

int[] insertItemAtTop(int[] stack, int newCard)
{
    return stack ~ newCard;
}

int[] removeItem(int[] stack, int position)
{
    return stack[0 .. position] ~ stack[position + 1 .. $];
}

int[] removeItemFromTop(int[] stack)
{
    return stack[0 .. $ - 1];
}

int[] insertItemAtBottom(int[] stack, int newCard)
{
    return newCard ~ stack;
}

int[] removeItemAtBottom(int[] stack)
{
    return stack[1 .. $];
}

bool checkSizeOfStack(int[] stack, int stackSize)
{
    return stack.length == stackSize;
}
