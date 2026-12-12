#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsGridII(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {1, 0, 2};
    int a1[] = {1, 0, 2};
    int *g1[] = {a0, a1};
    int c1[] = {3, 3};
    CHECK_EQ_INT(minOperationsGridII(g1, 2, c1), 0);

    int b0[] = {1, 1, 1};
    int b1[] = {0, 0, 0};
    int *g2[] = {b0, b1};
    int c2[] = {3, 3};
    CHECK_EQ_INT(minOperationsGridII(g2, 2, c2), 3);

    int x0[] = {1};
    int x1[] = {2};
    int x2[] = {3};
    int *g3[] = {x0, x1, x2};
    int c3[] = {1, 1, 1};
    CHECK_EQ_INT(minOperationsGridII(g3, 3, c3), 2);

    puts("3122. Minimum Number of Operations to Satisfy Conditions: OK");
    return 0;
}
