#include "test_util.h"

int maxIncreaseFixing(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[4] = {3, 0, 8, 4};
    int a1[4] = {2, 4, 5, 7};
    int a2[4] = {9, 2, 6, 3};
    int *g1[3] = {a0, a1, a2};
    int cs[1] = {4};
    CHECK_EQ_INT(maxIncreaseFixing(g1, 3, cs), 27);

    int b0[3] = {0, 0, 0};
    int b1[3] = {0, 0, 0};
    int b2[3] = {0, 0, 0};
    int *g2[3] = {b0, b1, b2};
    int cs2[1] = {3};
    CHECK_EQ_INT(maxIncreaseFixing(g2, 3, cs2), 0);
    puts("807. Max Increase to Keep City Skyline: OK");
    return 0;
}