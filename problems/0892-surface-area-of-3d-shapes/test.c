#include "test_util.h"

int surfaceArea(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[1] = {2};
    int *g1[1] = {a0};
    int cs[1] = {1};
    CHECK_EQ_INT(surfaceArea(g1, 1, cs), 10);

    int b0[2] = {1, 2}, b1[2] = {3, 4};
    int *g2[2] = {b0, b1};
    int cs2[1] = {2};
    CHECK_EQ_INT(surfaceArea(g2, 2, cs2), 34);

    int c0[2] = {1, 0}, c1[2] = {0, 2};
    int *g3[2] = {c0, c1};
    CHECK_EQ_INT(surfaceArea(g3, 2, cs2), 16);

    puts("892. Surface Area of 3D Shapes: OK");
    return 0;
}