#include <stdbool.h>
#include "test_util.h"

int deleteGreatestValue(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r0[3] = {1, 2, 4};
    int r1[3] = {3, 3, 1};
    int *g1[2] = {r0, r1};
    int cs1[2] = {3, 3};
    CHECK_EQ_INT(deleteGreatestValue(g1, 2, cs1), 8);

    int s0[3] = {10, 10, 10};
    int *g2[1] = {s0};
    int cs2[1] = {3};
    CHECK_EQ_INT(deleteGreatestValue(g2, 1, cs2), 30);

    int t0[1] = {5};
    int t1[1] = {1};
    int *g3[2] = {t0, t1};
    int cs3[2] = {1, 1};
    CHECK_EQ_INT(deleteGreatestValue(g3, 2, cs3), 5);

    puts("2500. Delete Greatest Value in Each Row: OK");
    return 0;
}