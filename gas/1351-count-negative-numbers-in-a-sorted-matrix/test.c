#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countNegatives(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r1[] = {4, 3, 2, -1};
    int r2[] = {3, 2, 1, -1};
    int r3[] = {1, 1, -1, -2};
    int r4[] = {-1, -1, -1, -1};
    int *g1[] = {r1, r2, r3, r4};
    int cs1[] = {4, 4, 4, 4};
    CHECK_EQ_INT(countNegatives(g1, 4, cs1), 8);

    int a[] = {3, 2};
    int b[] = {1, 0};
    int *g2[] = {a, b};
    int cs2[] = {2, 2};
    CHECK_EQ_INT(countNegatives(g2, 2, cs2), 0);

    int c[] = {-1};
    int *g3[] = {c};
    int cs3[] = {1};
    CHECK_EQ_INT(countNegatives(g3, 1, cs3), 1);

    int d1[] = {-5, -4, 0, 1};
    int d2[] = {-3, -2};
    int *g4[] = {d1, d2};
    int cs4[] = {4, 2};
    CHECK_EQ_INT(countNegatives(g4, 2, cs4), 4);

    int e1[] = {1, -1};
    int *g5[] = {e1};
    int cs5[] = {2};
    CHECK_EQ_INT(countNegatives(g5, 1, cs5), 1);

    puts("1351. Count Negative Numbers in a Sorted Matrix: OK");
    return 0;
}
