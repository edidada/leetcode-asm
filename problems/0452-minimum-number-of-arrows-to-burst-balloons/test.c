#include "leetcode.h"
#include "test_util.h"

static int run(int **p, int n)
{
    int cs[16];
    for (int i = 0; i < n; i++) {
        cs[i] = 2;
    }
    return findMinArrowShots(p, n, cs);
}

int main(void)
{
    int a1[] = {10, 16}, a2[] = {2, 8}, a3[] = {1, 6}, a4[] = {7, 12};
    int *a[] = {a1, a2, a3, a4};
    CHECK_EQ_INT(run(a, 4), 2);

    int b1[] = {1, 2}, b2[] = {3, 4}, b3[] = {5, 6}, b4[] = {7, 8};
    int *b[] = {b1, b2, b3, b4};
    CHECK_EQ_INT(run(b, 4), 4);

    int c1[] = {1, 2}, c2[] = {2, 3}, c3[] = {3, 4}, c4[] = {4, 5};
    int *c[] = {c1, c2, c3, c4};
    CHECK_EQ_INT(run(c, 4), 2);

    int d1[] = {-2147483648, -2147483647}, d2[] = {2147483646, 2147483647};
    int *d[] = {d1, d2};
    CHECK_EQ_INT(run(d, 2), 2);

    int e1[] = {2, 3}, e2[] = {2, 3};
    int *e[] = {e1, e2};
    CHECK_EQ_INT(run(e, 2), 1);

    puts("452. Minimum Number of Arrows to Burst Balloons: OK");
    return 0;
}
