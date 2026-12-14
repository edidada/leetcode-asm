#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int n = 0;
    int e0[] = {1, 2};
    int e1[] = {1, 3};
    int e2[] = {2, 3};
    int *ed1[3] = {e0, e1, e2};
    int c1[3] = {2, 2, 2};
    int *r1 = findRedundantDirectedConnection(ed1, 3, c1, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_EQ_INT(r1[0], 2);
    CHECK_EQ_INT(r1[1], 3);

    int f0[] = {1, 2};
    int f1[] = {2, 3};
    int f2[] = {3, 4};
    int f3[] = {4, 1};
    int f4[] = {1, 5};
    int *ed2[5] = {f0, f1, f2, f3, f4};
    int c2[5] = {2, 2, 2, 2, 2};
    int *r2 = findRedundantDirectedConnection(ed2, 5, c2, &n);
    CHECK_EQ_INT(r2[0], 4);
    CHECK_EQ_INT(r2[1], 1);

    int g0[] = {2, 1};
    int g1[] = {3, 1};
    int g2[] = {4, 2};
    int g3[] = {1, 4};
    int *ed3[4] = {g0, g1, g2, g3};
    int c3[4] = {2, 2, 2, 2};
    int *r3 = findRedundantDirectedConnection(ed3, 4, c3, &n);
    CHECK_EQ_INT(r3[0], 2);
    CHECK_EQ_INT(r3[1], 1);

    int h0[] = {1, 2};
    int h1[] = {2, 1};
    int *ed4[2] = {h0, h1};
    int c4[2] = {2, 2};
    int *r4 = findRedundantDirectedConnection(ed4, 2, c4, &n);
    CHECK_EQ_INT(r4[0], 2);
    CHECK_EQ_INT(r4[1], 1);
    puts("685. Redundant Connection II: OK");
    return 0;
}