#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minCost(int n, int **edges, int edgesSize, int *edgesColSize, int k);

int main(void)
{
    int a0[] = {0, 1, 4};
    int a1[] = {1, 2, 3};
    int a2[] = {1, 3, 2};
    int a3[] = {3, 4, 6};
    int *g1[] = {a0, a1, a2, a3};
    int c1[] = {3, 3, 3, 3};
    CHECK_EQ_INT(minCost(5, g1, 4, c1, 2), 4);

    int b0[] = {0, 1, 5};
    int b1[] = {1, 2, 5};
    int b2[] = {2, 3, 5};
    int *g2[] = {b0, b1, b2};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(minCost(4, g2, 3, c2, 1), 5);

    int d0[] = {0, 1, 1};
    int d1[] = {1, 2, 2};
    int *g3[] = {d0, d1};
    int c3[] = {3, 3};
    CHECK_EQ_INT(minCost(3, g3, 2, c3, 3), 0);

    int e0[] = {0, 1, 10};
    int e1[] = {1, 2, 1};
    int e2[] = {2, 3, 10};
    int *g4[] = {e0, e1, e2};
    int c4[] = {3, 3, 3};
    CHECK_EQ_INT(minCost(4, g4, 3, c4, 2), 10);

    puts("3613. Minimize Maximum Component Cost: OK");
    return 0;
}
