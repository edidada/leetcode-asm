#include "test_util.h"

int *spiralOrder(int **matrix, int m, int n, int *returnSize);

static void check(int **m, int rows, int cols, int *expect, int n)
{
    int sz = 0;
    int *r = spiralOrder(m, rows, cols, &sz);
    CHECK_EQ_INT(sz, n);
    CHECK_INT_ARRAY(r, expect, n);
}

int main(void)
{
    int a0[] = {1, 2, 3};
    int a1[] = {4, 5, 6};
    int a2[] = {7, 8, 9};
    int *g1[] = {a0, a1, a2};
    int e1[] = {1, 2, 3, 6, 9, 8, 7, 4, 5};
    check(g1, 3, 3, e1, 9);

    int b0[] = {1, 2, 3, 4};
    int b1[] = {5, 6, 7, 8};
    int b2[] = {9, 10, 11, 12};
    int *g2[] = {b0, b1, b2};
    int e2[] = {1, 2, 3, 4, 8, 12, 11, 10, 9, 5, 6, 7};
    check(g2, 3, 4, e2, 12);

    int c0[] = {1};
    int *g3[] = {c0};
    int e3[] = {1};
    check(g3, 1, 1, e3, 1);

    int d0[] = {1, 2};
    int d1[] = {3, 4};
    int *g4[] = {d0, d1};
    int e4[] = {1, 2, 4, 3};
    check(g4, 2, 2, e4, 4);

    puts("54. Spiral Matrix: OK");
    return 0;
}
