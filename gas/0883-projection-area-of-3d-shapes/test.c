#include "test_util.h"

int projectionArea(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[2] = {1, 2}, a1[2] = {3, 4};
    int *g[2] = {a0, a1};
    int cs[1] = {2};
    CHECK_EQ_INT(projectionArea(g, 2, cs), 17);
    int b0[1] = {2}, b1[1] = {2}, b2[1] = {2};
    int *g2[3] = {b0, b1, b2};
    int cs2[1] = {1};
    CHECK_EQ_INT(projectionArea(g2, 3, cs2), 11);
    puts("883. Projection Area of 3D Shapes: OK");
    return 0;
}