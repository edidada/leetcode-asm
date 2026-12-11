#include "test_util.h"

int lengthOfLongestSubsequence(int *nums, int numsSize, int target);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(lengthOfLongestSubsequence(a1, 5, 9), 3);

    int a2[] = {4, 1, 3, 2, 1, 5};
    CHECK_EQ_INT(lengthOfLongestSubsequence(a2, 6, 7), 4);

    int a3[] = {1, 1, 5, 4, 5};
    CHECK_EQ_INT(lengthOfLongestSubsequence(a3, 5, 3), -1);

    int a4[] = {2, 2, 3};
    CHECK_EQ_INT(lengthOfLongestSubsequence(a4, 3, 5), 2);

    int a5[] = {5};
    CHECK_EQ_INT(lengthOfLongestSubsequence(a5, 1, 5), 1);

    puts("2915. Length of the Longest Subsequence That Sums to Target: OK");
    return 0;
}
