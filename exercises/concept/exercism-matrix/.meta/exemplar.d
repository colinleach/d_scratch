module exercism_matrix;

int[][] blankImage(int rows, int columns)
{
    return new int[][](rows, columns);
}

int[][] copyImage(const int[][] image)
{
    int[][] copy;

    foreach (row; image)
    {
        copy ~= row.dup;
    }

    return copy;
}

int[][] frown(const int[][] image, int first, int last)
{
    int[][] result = copyImage(image);

    foreach (i; first .. last + 1)
    {
        result[i] = image[first + last - i].dup;
    }

    return result;
}

int[][] sideBySide(const int[][] left, const int[][] right)
{
    int[][] result;

    foreach (i, row; left)
    {
        int[] joined = row.dup;
        joined ~= right[i];
        result ~= joined;
    }

    return result;
}

int[][] columnCounts(const int[][] image)
{
    int[][] result = copyImage(image);

    foreach (column; 0 .. image[0].length)
    {
        int count = 0;

        foreach (row; image)
        {
            count += row[column];
        }

        foreach (row; result)
        {
            row[column] *= count;
        }
    }

    return result;
}
