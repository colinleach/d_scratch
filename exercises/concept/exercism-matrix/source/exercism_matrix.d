module exercism_matrix;

int[][] blankImage(int rows, int columns)
{
    assert(false, "Please implement the blankImage function");
}

int[][] copyImage(const int[][] image)
{
    assert(false, "Please implement the copyImage function");
}

int[][] frown(const int[][] image, int first, int last)
{
    assert(false, "Please implement the frown function");
}

int[][] sideBySide(const int[][] left, const int[][] right)
{
    assert(false, "Please implement the sideBySide function");
}

int[][] columnCounts(const int[][] image)
{
    assert(false, "Please implement the columnCounts function");
}

unittest
{
    // Task 1: Make a blank image

    // Two rows of three
    assert(blankImage(2, 3) == [[0, 0, 0], [0, 0, 0]]);

    // Three rows of one
    assert(blankImage(3, 1) == [[0], [0], [0]]);

    auto image = blankImage(2, 2);
    image[0][0] = 1;

    // The rows are separate
    assert(image == [[1, 0], [0, 0]]);
}

unittest
{
    // Task 2: Copy an image

    int[][] original = [[1, 2], [3, 4]];
    int[][] copy = copyImage(original);

    // The copy looks the same
    assert(copy == [[1, 2], [3, 4]]);

    copy[0][0] = 9;

    // Changing the copy leaves the original
    assert(original == [[1, 2], [3, 4]]);

    original[1][1] = 7;

    // Changing the original leaves the copy
    assert(copy == [[9, 2], [3, 4]]);
}

unittest
{
    // Task 3: Make the logo frown

    immutable int[][] face = [
        [1, 0, 0, 1],
        [0, 0, 0, 0],
        [1, 0, 0, 1],
        [0, 1, 1, 0],
    ];
    int[][] sad = frown(face, 2, 3);

    // The mouth is turned over
    assert(sad == [[1, 0, 0, 1], [0, 0, 0, 0], [0, 1, 1, 0], [1, 0, 0, 1]]);

    sad[0][0] = 9;

    // The image that was given is not changed
    assert(face[0][0] == 1 && face[2] == [1, 0, 0, 1]);

    // Three rows are reversed
    assert(frown([[1], [2], [3], [4]], 0, 2) == [[3], [2], [1], [4]]);

    // A single row stays the same
    assert(frown([[1], [2]], 1, 1) == [[1], [2]]);
}

unittest
{
    // Task 4: Put two stickers side by side

    int[][] left = [[1, 0], [0, 1]];
    int[][] right = [[2], [3]];
    auto both = sideBySide(left, right);

    // The rows are joined
    assert(both == [[1, 0, 2], [0, 1, 3]]);

    both[0][0] = 9;

    // The stickers that were given are not changed
    assert(left[0][0] == 1);

    // A sticker beside itself
    assert(sideBySide(left, left) == [[1, 0, 1, 0], [0, 1, 0, 1]]);
}

unittest
{
    // Task 5: Count the dots in each column

    immutable int[][] face = [
        [1, 0, 0, 1],
        [0, 0, 0, 0],
        [1, 0, 0, 1],
        [0, 1, 1, 0],
    ];
    auto counted = columnCounts(face);

    // Each dot shows its column's count
    assert(counted == [[2, 0, 0, 2], [0, 0, 0, 0], [2, 0, 0, 2], [0, 1, 1, 0]]);

    // The image that was given is not changed
    assert(face[0][0] == 1);

    // A wider image
    assert(columnCounts([[1, 1, 0], [0, 1, 0], [0, 1, 0]]) == [[1, 3, 0], [0, 3, 0], [0, 3, 0]]);
}
