#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool satisfiesConditions(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {1, 0, 2};
    int a1[] = {1, 0, 2};
    int *g1[] = {a0, a1};
    int c1[] = {3, 3};
    CHECK(satisfiesConditions(g1, 2, c1));

    int b0[] = {1, 1, 1};
    int b1[] = {0, 0, 0};
    int *g2[] = {b0, b1};
    int c2[] = {3, 3};
    CHECK(!satisfiesConditions(g2, 2, c2));

    int x0[] = {1};
    int x1[] = {2};
    int x2[] = {3};
    int *g3[] = {x0, x1, x2};
    int c3[] = {1, 1, 1};
    CHECK(!satisfiesConditions(g3, 3, c3));

    puts("3142. Check if Grid Satisfies Conditions: OK");
    return 0;
}
