#include "test_util.h"

int minCost(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r1a[] = {1, 1, 1, 1}, r1b[] = {2, 2, 2, 2}, r1c[] = {1, 1, 1, 1}, r1d[] = {2, 2, 2, 2};
    int *g1[] = {r1a, r1b, r1c, r1d};
    int c1[4] = {4, 4, 4, 4};
    CHECK_EQ_INT(minCost(g1, 4, c1), 3);

    int r2a[] = {1, 1, 3}, r2b[] = {3, 2, 2}, r2c[] = {1, 1, 4};
    int *g2[] = {r2a, r2b, r2c};
    int c2[3] = {3, 3, 3};
    CHECK_EQ_INT(minCost(g2, 3, c2), 0);

    int r3a[] = {1, 2}, r3b[] = {4, 3};
    int *g3[] = {r3a, r3b};
    int c3[2] = {2, 2};
    CHECK_EQ_INT(minCost(g3, 2, c3), 1);

    int r4a[] = {2, 2, 2}, r4b[] = {2, 2, 2};
    int *g4[] = {r4a, r4b};
    int c4[2] = {3, 3};
    CHECK_EQ_INT(minCost(g4, 2, c4), 3);

    int r5a[] = {4};
    int *g5[] = {r5a};
    int c5[1] = {1};
    CHECK_EQ_INT(minCost(g5, 1, c5), 0);
    puts("1368. Minimum Cost to Make at Least One Valid Path in a Grid: OK");
    return 0;
}