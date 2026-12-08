#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minCost(int m, int n, int **waitCost, int waitCostSize,
                  int *waitCostColSize);

int main(void)
{
    int r1a[] = {1, 2};
    int *g1[] = {r1a};
    int c1[] = {2};
    CHECK_EQ_INT(minCost(1, 2, g1, 1, c1), 3);

    int r2a[] = {3, 5};
    int r2b[] = {2, 4};
    int *g2[] = {r2a, r2b};
    int c2[] = {2, 2};
    CHECK_EQ_INT(minCost(2, 2, g2, 2, c2), 9);

    int r3a[] = {6, 1, 4};
    int r3b[] = {3, 2, 5};
    int *g3[] = {r3a, r3b};
    int c3[] = {3, 3};
    CHECK_EQ_INT(minCost(2, 3, g3, 2, c3), 16);

    int r4a[] = {1, 1};
    int r4b[] = {1, 1};
    int *g4[] = {r4a, r4b};
    int c4[] = {2, 2};
    CHECK_EQ_INT(minCost(2, 2, g4, 2, c4), 8);

    puts("3603. Minimum Cost Path with Alternating Directions II: OK");
    return 0;
}
