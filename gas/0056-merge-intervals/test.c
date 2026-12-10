#include "test_util.h"

int *mergeIntervals(int **intervals, int n, int *returnSize);

static void check(int **g, int n, int *expect, int en)
{
    int sz = 0;
    int *r = mergeIntervals(g, n, &sz);
    CHECK_EQ_INT(sz, en);
    CHECK_INT_ARRAY(r, expect, en * 2);
}

int main(void)
{
    int a0[] = {1, 3};
    int a1[] = {2, 6};
    int a2[] = {8, 10};
    int a3[] = {15, 18};
    int *g1[] = {a0, a1, a2, a3};
    int e1[] = {1, 6, 8, 10, 15, 18};
    check(g1, 4, e1, 3);

    int b0[] = {1, 4};
    int b1[] = {4, 5};
    int *g2[] = {b0, b1};
    int e2[] = {1, 5};
    check(g2, 2, e2, 1);

    int c0[] = {1, 4};
    int c1[] = {2, 3};
    int *g3[] = {c0, c1};
    int e3[] = {1, 4};
    check(g3, 2, e3, 1);

    int d0[] = {1, 4};
    int d1[] = {0, 2};
    int d2[] = {3, 5};
    int *g4[] = {d0, d1, d2};
    int e4[] = {0, 5};
    check(g4, 3, e4, 1);

    puts("56. Merge Intervals: OK");
    return 0;
}
