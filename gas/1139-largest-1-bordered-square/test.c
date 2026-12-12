#include "test_util.h"

int largest1BorderedSquare(int **grid, int n, int *colSize);

int main(void)
{
    int r1a[3] = {1, 1, 1};
    int r1b[3] = {1, 0, 1};
    int r1c[3] = {1, 1, 1};
    int *g1[3] = {r1a, r1b, r1c};
    int cs1[3] = {3, 3, 3};
    CHECK_EQ_INT(largest1BorderedSquare(g1, 3, cs1), 9);

    int r2a[4] = {1, 1, 0, 1};
    int r2b[4] = {1, 1, 0, 1};
    int r2c[4] = {1, 1, 1, 1};
    int *g2[3] = {r2a, r2b, r2c};
    int cs2[3] = {4, 4, 4};
    CHECK_EQ_INT(largest1BorderedSquare(g2, 3, cs2), 4);

    int r3a[1] = {0};
    int *g3[1] = {r3a};
    int cs3[1] = {1};
    CHECK_EQ_INT(largest1BorderedSquare(g3, 1, cs3), 0);

    int r4a[2] = {1, 1};
    int r4b[2] = {1, 0};
    int *g4[2] = {r4a, r4b};
    int cs4[2] = {2, 2};
    CHECK_EQ_INT(largest1BorderedSquare(g4, 2, cs4), 1);
    puts("1139. Largest 1-Bordered Square: OK");
    return 0;
}