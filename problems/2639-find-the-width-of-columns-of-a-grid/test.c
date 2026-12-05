#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findColumnWidth(int **grid, int gridSize, int *gridColSize, int *returnSize);

int main(void)
{
    int r0[] = {1};
    int r1[] = {22};
    int r2[] = {333};
    int *g1[] = {r0, r1, r2};
    int cs1[] = {1};
    int n1 = 0;
    int *res1 = findColumnWidth(g1, 3, cs1, &n1);
    int e1[] = {3};
    CHECK_EQ_INT(n1, 1);
    CHECK_INT_ARRAY(res1, e1, 1);

    int a0[] = {-15, 1, 3};
    int a1[] = {15, 7, 12};
    int a2[] = {5, 6, -2};
    int *g2[] = {a0, a1, a2};
    int cs2[] = {3, 3, 3};
    int n2 = 0;
    int *res2 = findColumnWidth(g2, 3, cs2, &n2);
    int e2[] = {3, 1, 2};
    CHECK_EQ_INT(n2, 3);
    CHECK_INT_ARRAY(res2, e2, 3);

    int b0[] = {1, 2, 3};
    int b1[] = {4, 5, 6};
    int *g3[] = {b0, b1};
    int cs3[] = {3, 3};
    int n3 = 0;
    int *res3 = findColumnWidth(g3, 2, cs3, &n3);
    int e3[] = {1, 1, 1};
    CHECK_EQ_INT(n3, 3);
    CHECK_INT_ARRAY(res3, e3, 3);

    int c0[] = {0, -1000000000};
    int c1[] = {12345, 6};
    int *g4[] = {c0, c1};
    int cs4[] = {2, 2};
    int n4 = 0;
    int *res4 = findColumnWidth(g4, 2, cs4, &n4);
    int e4[] = {5, 11};
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(res4, e4, 2);

    puts("2639. Find the Width of Columns of a Grid: OK");
    return 0;
}
