#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

static void check(int **nums, int k, int *cols, int el, int er)
{
    int returnSize = 0;
    int *r = smallestRange(nums, k, cols, &returnSize);
    CHECK_EQ_INT(returnSize, 2);
    CHECK_EQ_INT(r[0], el);
    CHECK_EQ_INT(r[1], er);
}

int main(void)
{
    int l1[] = {4, 10, 15, 24, 26};
    int l2[] = {0, 9, 12, 20};
    int l3[] = {5, 18, 22, 30};
    int *n1[] = {l1, l2, l3};
    int c1[] = {5, 4, 4};
    check(n1, 3, c1, 20, 24);

    int m1[] = {1, 2, 3};
    int m2[] = {1, 2, 3};
    int m3[] = {1, 2, 3};
    int *n2[] = {m1, m2, m3};
    int c2[] = {3, 3, 3};
    check(n2, 3, c2, 1, 1);

    int p1[] = {10, 10};
    int p2[] = {11, 11};
    int *n3[] = {p1, p2};
    int c3[] = {2, 2};
    check(n3, 2, c3, 10, 11);

    puts("632. Smallest Range Covering Elements from K Lists: OK");
    return 0;
}
