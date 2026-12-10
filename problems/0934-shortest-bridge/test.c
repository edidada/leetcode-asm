#include "test_util.h"

int shortestBridge(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[2] = {0, 1}, a1[2] = {1, 0};
    int *g1[2] = {a0, a1};
    int cs[1] = {2};
    CHECK_EQ_INT(shortestBridge(g1, 2, cs), 1);

    int b0[3] = {0, 1, 0}, b1[3] = {0, 0, 0}, b2[3] = {0, 0, 1};
    int *g2[3] = {b0, b1, b2};
    int cs2[1] = {3};
    CHECK_EQ_INT(shortestBridge(g2, 3, cs2), 2);

    int c0[5] = {1, 1, 1, 1, 1}, c1[5] = {1, 0, 0, 0, 1}, c2[5] = {1, 0, 1, 0, 1};
    int c3[5] = {1, 0, 0, 0, 1}, c4[5] = {1, 1, 1, 1, 1};
    int *g3[5] = {c0, c1, c2, c3, c4};
    int cs3[1] = {5};
    CHECK_EQ_INT(shortestBridge(g3, 5, cs3), 1);
    puts("934. Shortest Bridge: OK");
    return 0;
}