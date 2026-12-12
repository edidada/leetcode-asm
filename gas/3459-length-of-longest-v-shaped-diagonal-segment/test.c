#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int lenOfVDiagonal(int **grid, int gridSize, int *gridColSize);

static int run(int rows, int cols, int *flat)
{
    int *rowsPtr[8];
    int sizes[8];
    for (int r = 0; r < rows; ++r) {
        rowsPtr[r] = flat + r * cols;
        sizes[r] = cols;
    }
    return lenOfVDiagonal(rowsPtr, rows, sizes);
}

int main(void)
{
    int g1[] = {
        2, 2, 1, 2, 2,
        2, 0, 2, 2, 0,
        2, 0, 1, 1, 0,
        1, 0, 2, 2, 2,
        2, 0, 0, 2, 2
    };
    CHECK_EQ_INT(run(5, 5, g1), 5);

    int g2[] = {
        2, 2, 2, 2, 2,
        2, 0, 2, 2, 0,
        2, 0, 1, 1, 0,
        1, 0, 2, 2, 2,
        2, 0, 0, 2, 2
    };
    CHECK_EQ_INT(run(5, 5, g2), 4);

    int g3[] = {
        1, 2, 2, 2, 2,
        2, 2, 2, 2, 0,
        2, 0, 0, 0, 0,
        0, 0, 2, 2, 2,
        2, 0, 0, 2, 0
    };
    CHECK_EQ_INT(run(5, 5, g3), 5);

    int g4[] = {1};
    CHECK_EQ_INT(run(1, 1, g4), 1);

    int g5[] = {1, 2, 0};
    CHECK_EQ_INT(run(1, 3, g5), 1);

    int g6[] = {
        1, 0, 0,
        0, 2, 0,
        0, 0, 0
    };
    CHECK_EQ_INT(run(3, 3, g6), 3);

    int g7[] = {
        1, 2, 2,
        2, 2, 2,
        2, 2, 2
    };
    CHECK_EQ_INT(run(3, 3, g7), 2);

    puts("3459. Length of Longest V-Shaped Diagonal Segment: OK");
    return 0;
}
