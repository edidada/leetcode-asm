#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxSum(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {6, 2, 1, 3};
    int a1[] = {4, 2, 1, 5};
    int a2[] = {9, 2, 8, 7};
    int a3[] = {4, 1, 2, 9};
    int *g1[] = {a0, a1, a2, a3};
    int c1[] = {4, 4, 4, 4};
    CHECK_EQ_INT(maxSum(g1, 4, c1), 30);

    int b0[] = {1, 2, 3};
    int b1[] = {4, 5, 6};
    int b2[] = {7, 8, 9};
    int *g2[] = {b0, b1, b2};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(maxSum(g2, 3, c2), 35);

    int d0[] = {-1, -1, -1};
    int d1[] = {-1, -1, -1};
    int d2[] = {-1, -1, -1};
    int *g3[] = {d0, d1, d2};
    int c3[] = {3, 3, 3};
    CHECK_EQ_INT(maxSum(g3, 3, c3), -7);

    int e0[] = {1, 1, 1, 1};
    int e1[] = {1, 1, 1, 1};
    int e2[] = {1, 1, 1, 1};
    int *g4[] = {e0, e1, e2};
    int c4[] = {4, 4, 4};
    CHECK_EQ_INT(maxSum(g4, 3, c4), 7);

    puts("2428. Maximum Sum of an Hourglass: OK");
    return 0;
}
