#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countLatticePoints(int **circles, int circlesSize, int *circlesColSize);

static void check(int **circles, int n, int expected)
{
    int col[3] = {3, 3, 3};
    CHECK_EQ_INT(countLatticePoints(circles, n, col), expected);
}

int main(void)
{
    int c1[] = {2, 2, 1};
    int *g1[] = {c1};
    check(g1, 1, 5);

    int c2[] = {1, 2, 1};
    int *g2[] = {c2};
    check(g2, 1, 5);

    int c3[] = {2, 2, 1};
    int c4[] = {3, 3, 1};
    int *g3[] = {c3, c4};
    check(g3, 2, 8);

    int c5[] = {0, 0, 0};
    int *g4[] = {c5};
    check(g4, 1, 1);

    int c6[] = {1, 1, 2};
    int *g5[] = {c6};
    check(g5, 1, 13);

    puts("2249. Count Lattice Points Inside a Circle: OK");
    return 0;
}
