#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPyramids(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int g1r0[] = {0, 1, 1, 0};
    int g1r1[] = {1, 1, 1, 1};
    int *g1[] = {g1r0, g1r1};
    int c1[] = {4, 4};
    CHECK_EQ_INT(countPyramids(g1, 2, c1), 2);

    int g2r0[] = {1, 1, 1};
    int g2r1[] = {1, 1, 1};
    int *g2[] = {g2r0, g2r1};
    int c2[] = {3, 3};
    CHECK_EQ_INT(countPyramids(g2, 2, c2), 2);

    int g3r0[] = {1, 1, 1, 1, 0};
    int g3r1[] = {1, 1, 1, 1, 1};
    int g3r2[] = {1, 1, 1, 1, 1};
    int g3r3[] = {0, 1, 0, 0, 1};
    int *g3[] = {g3r0, g3r1, g3r2, g3r3};
    int c3[] = {5, 5, 5, 5};
    CHECK_EQ_INT(countPyramids(g3, 4, c3), 13);

    int g4r0[] = {1, 1, 1};
    int g4r1[] = {1, 1, 1};
    int g4r2[] = {1, 1, 1};
    int *g4[] = {g4r0, g4r1, g4r2};
    int c4[] = {3, 3, 3};
    CHECK_EQ_INT(countPyramids(g4, 3, c4), 4);

    int g5r0[] = {0};
    int *g5[] = {g5r0};
    int c5[] = {1};
    CHECK_EQ_INT(countPyramids(g5, 1, c5), 0);

    puts("2088. Count Fertile Pyramids in a Land: OK");
    return 0;
}
