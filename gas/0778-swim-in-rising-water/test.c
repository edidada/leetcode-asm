#include <stdbool.h>
#include "test_util.h"

int swimInWater(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[2] = {0,2};
    int a1[2] = {1,3};
    int *g1[2] = {a0, a1};
    int cs1[1] = {2};
    CHECK_EQ_INT(swimInWater(g1, 2, cs1), 3);

    int b0[5] = {0,1,2,3,4};
    int b1[5] = {24,23,22,21,5};
    int b2[5] = {12,13,14,15,16};
    int b3[5] = {11,17,18,19,20};
    int b4[5] = {10,9,8,7,6};
    int *g2[5] = {b0, b1, b2, b3, b4};
    int cs2[1] = {5};
    CHECK_EQ_INT(swimInWater(g2, 5, cs2), 16);

    int c0[1] = {0};
    int *g3[1] = {c0};
    int cs3[1] = {1};
    CHECK_EQ_INT(swimInWater(g3, 1, cs3), 0);

    puts("778. Swim in Rising Water: OK");
    return 0;
}