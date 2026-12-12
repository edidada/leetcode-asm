#include "test_util.h"

int uniquePathsIII(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[4] = {1, 0, 0, 0}, a1[4] = {0, 0, 0, 0}, a2[4] = {0, 0, 2, -1};
    int *g1[3] = {a0, a1, a2};
    int cs1[1] = {4};
    CHECK_EQ_INT(uniquePathsIII(g1, 3, cs1), 2);

    int b0[2] = {0, 1}, b1[2] = {2, 0};
    int *g2[2] = {b0, b1};
    int cs2[1] = {2};
    CHECK_EQ_INT(uniquePathsIII(g2, 2, cs2), 0);

    int c0[2] = {1, 0}, c1[2] = {2, 0};
    int *g3[2] = {c0, c1};
    int cs3[1] = {2};
    CHECK_EQ_INT(uniquePathsIII(g3, 2, cs3), 1);
    puts("980. Unique Paths III: OK");
    return 0;
}