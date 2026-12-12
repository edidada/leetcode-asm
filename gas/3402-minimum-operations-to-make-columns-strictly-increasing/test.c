#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minimumOperations(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {3, 2}, a1[] = {1, 3}, a2[] = {3, 4}, a3[] = {0, 1};
    int *g1[] = {a0, a1, a2, a3};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minimumOperations(g1, 4, c1), 15);

    int b0[] = {1, 1}, b1[] = {1, 1}, b2[] = {1, 1};
    int *g2[] = {b0, b1, b2};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(minimumOperations(g2, 3, c2), 6);

    int d0[] = {1, 2, 3};
    int *g3[] = {d0};
    int c3[] = {3};
    CHECK_EQ_INT(minimumOperations(g3, 1, c3), 0);

    int e0[] = {5};
    int e1[] = {3};
    int *g4[] = {e0, e1};
    int c4[] = {1, 1};
    CHECK_EQ_INT(minimumOperations(g4, 2, c4), 3);

    int f0[] = {9, 9, 9};
    int f1[] = {1, 1, 1};
    int *g5[] = {f0, f1};
    int c5[] = {3, 3};
    CHECK_EQ_INT(minimumOperations(g5, 2, c5), 27);

    puts("3402. Minimum Operations to Make Columns Strictly Increasing: OK");
    return 0;
}
