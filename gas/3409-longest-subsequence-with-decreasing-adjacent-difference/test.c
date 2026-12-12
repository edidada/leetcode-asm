#include "test_util.h"

int longestSubsequence(int *nums, int numsSize);

int main(void)
{
    int a1[] = {16, 6, 3};
    CHECK_EQ_INT(longestSubsequence(a1, 3), 3);

    int a2[] = {6, 5, 3, 4, 2, 1};
    CHECK_EQ_INT(longestSubsequence(a2, 6), 4);

    int a3[] = {10, 20, 10, 19, 10, 20};
    CHECK_EQ_INT(longestSubsequence(a3, 6), 5);

    int a4[] = {5};
    CHECK_EQ_INT(longestSubsequence(a4, 1), 1);

    puts("3409. Longest Subsequence With Decreasing Adjacent Difference: OK");
    return 0;
}
