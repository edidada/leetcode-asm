#include "test_util.h"

int orangesRotting(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r0[3] = {2, 1, 1}, r1[3] = {1, 1, 0}, r2[3] = {0, 1, 1};
    int *g1[3] = {r0, r1, r2};
    int c1[1] = {3};
    CHECK_EQ_INT(orangesRotting(g1, 3, c1), 4);

    int s0[3] = {2, 1, 1}, s1[3] = {0, 1, 1}, s2[3] = {1, 0, 1};
    int *g2[3] = {s0, s1, s2};
    CHECK_EQ_INT(orangesRotting(g2, 3, c1), -1);

    int t0[1] = {0};
    int *g3[1] = {t0};
    int c3[1] = {1};
    CHECK_EQ_INT(orangesRotting(g3, 1, c3), 0);
    puts("994. Rotting Oranges: OK");
    return 0;
}