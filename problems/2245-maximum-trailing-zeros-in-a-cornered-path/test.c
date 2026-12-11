#include "test_util.h"

int maxTrailingZeros(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r1[5][5] = {{23, 17, 15, 3, 20}, {8, 1, 20, 27, 11}, {9, 4, 6, 2, 21}, {40, 9, 1, 10, 6}, {22, 7, 4, 4, 1}};
    int *g1[5] = {r1[0], r1[1], r1[2], r1[3], r1[4]};
    int c = 5;
    CHECK_EQ_INT(maxTrailingZeros(g1, 5, &c), 3);

    int r2[2][2] = {{10, 10}, {10, 10}};
    int *g2[2] = {r2[0], r2[1]};
    int c2 = 2;
    CHECK_EQ_INT(maxTrailingZeros(g2, 2, &c2), 3);

    int r3[1][3] = {{10, 10, 10}};
    int *g3[1] = {r3[0]};
    int c3 = 3;
    CHECK_EQ_INT(maxTrailingZeros(g3, 1, &c3), 3);

    int r4[2][2] = {{1, 1}, {1, 1}};
    int *g4[2] = {r4[0], r4[1]};
    int c4 = 2;
    CHECK_EQ_INT(maxTrailingZeros(g4, 2, &c4), 0);

    puts("2245. Maximum Trailing Zeros in a Cornered Path: OK");
    return 0;
}
