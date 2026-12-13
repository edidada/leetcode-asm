#include "leetcode.h"
#include "test_util.h"

int islandPerimeter(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r0[] = {0, 1, 0, 0};
    int r1[] = {1, 1, 1, 0};
    int r2[] = {0, 1, 0, 0};
    int r3[] = {1, 1, 0, 0};
    int *g[] = {r0, r1, r2, r3};
    int cols[] = {4, 4, 4, 4};
    CHECK_EQ_INT(islandPerimeter(g, 4, cols), 16);

    int q0[] = {1};
    int *g2[] = {q0};
    int cols2[] = {1};
    CHECK_EQ_INT(islandPerimeter(g2, 1, cols2), 4);

    int w0[] = {1, 1};
    int *g3[] = {w0};
    int cols3[] = {2};
    CHECK_EQ_INT(islandPerimeter(g3, 1, cols3), 6);

    puts("463. Island Perimeter: OK");
    return 0;
}
