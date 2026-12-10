#include "test_util.h"

int getMaximumGold(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r0[3] = {0, 6, 0};
    int r1[3] = {5, 8, 7};
    int r2[3] = {0, 9, 0};
    int *g1[3] = {r0, r1, r2};
    int c1[3] = {3, 3, 3};
    CHECK_EQ_INT(getMaximumGold(g1, 3, c1), 24);

    int s0[3] = {1, 0, 7};
    int s1[3] = {2, 0, 6};
    int s2[3] = {3, 4, 5};
    int s3[3] = {0, 3, 0};
    int s4[3] = {9, 0, 20};
    int *g2[5] = {s0, s1, s2, s3, s4};
    int c2[5] = {3, 3, 3, 3, 3};
    CHECK_EQ_INT(getMaximumGold(g2, 5, c2), 28);

    int t0[1] = {5};
    int *g3[1] = {t0};
    int c3[1] = {1};
    CHECK_EQ_INT(getMaximumGold(g3, 1, c3), 5);
    puts("1219. Path with Maximum Gold: OK");
    return 0;
}