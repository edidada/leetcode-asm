#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long numberOfRightTriangles(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {0, 1, 0};
    int a1[] = {0, 1, 1};
    int a2[] = {0, 1, 0};
    int *g1[] = {a0, a1, a2};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(numberOfRightTriangles(g1, 3, c1), 2);

    int b0[] = {1, 0, 1};
    int b1[] = {1, 0, 0};
    int b2[] = {1, 0, 0};
    int *g2[] = {b0, b1, b2};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(numberOfRightTriangles(g2, 3, c2), 2);

    int d0[] = {1, 0, 0, 0};
    int d1[] = {0, 1, 0, 1};
    int d2[] = {1, 0, 0, 0};
    int *g3[] = {d0, d1, d2};
    int c3[] = {4, 4, 4};
    CHECK_EQ_INT(numberOfRightTriangles(g3, 3, c3), 0);

    puts("3128. Right Triangles: OK");
    return 0;
}
