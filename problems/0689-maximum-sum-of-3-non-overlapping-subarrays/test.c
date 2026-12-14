#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int n = 0;
    int a1[] = {1, 2, 1, 2, 6, 7, 5, 1};
    int *r1 = maxSumOfThreeSubarrays(a1, 8, 2, &n);
    CHECK_EQ_INT(n, 3);
    CHECK_EQ_INT(r1[0], 0);
    CHECK_EQ_INT(r1[1], 3);
    CHECK_EQ_INT(r1[2], 5);

    int a2[] = {1, 2, 1, 2, 1, 2, 1, 2, 1};
    int *r2 = maxSumOfThreeSubarrays(a2, 9, 2, &n);
    CHECK_EQ_INT(r2[0], 0);
    CHECK_EQ_INT(r2[1], 2);
    CHECK_EQ_INT(r2[2], 4);

    int a3[] = {4, 5, 1, 3, 2, 6};
    int *r3 = maxSumOfThreeSubarrays(a3, 6, 1, &n);
    CHECK_EQ_INT(r3[0], 0);
    CHECK_EQ_INT(r3[1], 1);
    CHECK_EQ_INT(r3[2], 5);
    puts("689. Maximum Sum of 3 Non-Overlapping Subarrays: OK");
    return 0;
}