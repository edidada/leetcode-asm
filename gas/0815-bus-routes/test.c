#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int r1[] = {1, 2, 7};
    int r2[] = {3, 6, 7};
    int *rt1[] = {r1, r2};
    int c1[] = {3, 3};
    CHECK_EQ_INT(numBusesToDestination(rt1, 2, c1, 1, 6), 2);

    int s1[] = {1, 2};
    int *rt2[] = {s1};
    int c2[] = {2};
    CHECK_EQ_INT(numBusesToDestination(rt2, 1, c2, 2, 2), 0);

    int t1[] = {1, 2};
    int t2[] = {3, 4};
    int *rt3[] = {t1, t2};
    int c3[] = {2, 2};
    CHECK_EQ_INT(numBusesToDestination(rt3, 2, c3, 1, 4), -1);

    int u1[] = {1, 2, 3};
    int u2[] = {2, 4};
    int *rt4[] = {u1, u2};
    int c4[] = {3, 2};
    CHECK_EQ_INT(numBusesToDestination(rt4, 2, c4, 1, 4), 2);

    puts("815. Bus Routes: OK");
    return 0;
}
