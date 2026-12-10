#include "test_util.h"

int longestSubarray(int *nums, int numsSize, int limit);

int main(void)
{
    int a[] = {8, 2, 4, 7};
    CHECK_EQ_INT(longestSubarray(a, 4, 4), 2);
    int b[] = {10, 1, 2, 4, 7, 2};
    CHECK_EQ_INT(longestSubarray(b, 6, 5), 4);
    int c[] = {4, 2, 2, 2, 4, 4, 2, 2};
    CHECK_EQ_INT(longestSubarray(c, 8, 0), 3);
    int d[] = {1, 5, 6, 7, 8, 10, 6, 5, 6};
    CHECK_EQ_INT(longestSubarray(d, 9, 4), 5);
    int e[] = {1};
    CHECK_EQ_INT(longestSubarray(e, 1, 0), 1);
    puts("1438. Longest Continuous Subarray With Absolute Diff <= Limit: OK");
    return 0;
}
