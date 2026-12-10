#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsGrid(int **grid, int gridSize, int *gridColSize, int x);

int main(void)
{
    int a1[] = {2, 4}, a2[] = {6, 8};
    int *g1[] = {a1, a2};
    int c1[] = {2, 2};
    CHECK_EQ_INT(minOperationsGrid(g1, 2, c1, 2), 4);

    int b1[] = {1, 5}, b2[] = {2, 3};
    int *g2[] = {b1, b2};
    int c2[] = {2, 2};
    CHECK_EQ_INT(minOperationsGrid(g2, 2, c2, 1), 5);

    int d1[] = {1, 2}, d2[] = {3, 4};
    int *g3[] = {d1, d2};
    int c3[] = {2, 2};
    CHECK_EQ_INT(minOperationsGrid(g3, 2, c3, 2), -1);

    int e1[] = {5, 5}, e2[] = {5, 5};
    int *g4[] = {e1, e2};
    int c4[] = {2, 2};
    CHECK_EQ_INT(minOperationsGrid(g4, 2, c4, 3), 0);

    int f1[] = {7};
    int *g5[] = {f1};
    int c5[] = {1};
    CHECK_EQ_INT(minOperationsGrid(g5, 1, c5, 5), 0);

    int h1[] = {1, 3, 5};
    int *g6[] = {h1};
    int c6[] = {3};
    CHECK_EQ_INT(minOperationsGrid(g6, 1, c6, 2), 2);

    puts("2033. Minimum Operations to Make a Uni-Value Grid: OK");
    return 0;
}
