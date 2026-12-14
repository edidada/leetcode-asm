#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a0[] = {1, 0};
    int a1[] = {0, 1};
    int *g1[2] = {a0, a1};
    int c1[2] = {2, 2};
    CHECK_EQ_INT(largestIsland(g1, 2, c1), 3);

    int b0[] = {1, 1};
    int b1[] = {1, 0};
    int *g2[2] = {b0, b1};
    CHECK_EQ_INT(largestIsland(g2, 2, c1), 4);

    int d0[] = {1, 1};
    int d1[] = {1, 1};
    int *g3[2] = {d0, d1};
    CHECK_EQ_INT(largestIsland(g3, 2, c1), 4);

    int e0[] = {0, 0};
    int e1[] = {0, 0};
    int *g4[2] = {e0, e1};
    CHECK_EQ_INT(largestIsland(g4, 2, c1), 1);

    int f0[] = {1, 0, 1};
    int f1[] = {1, 1, 1};
    int f2[] = {1, 1, 0};
    int *g5[3] = {f0, f1, f2};
    int c2[3] = {3, 3, 3};
    CHECK_EQ_INT(largestIsland(g5, 3, c2), 8);
    puts("827. Making A Large Island: OK");
    return 0;
}