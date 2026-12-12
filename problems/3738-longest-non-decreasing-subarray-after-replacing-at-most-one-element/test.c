#include "test_util.h"

int longestSubarray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 1, 2};
    CHECK_EQ_INT(longestSubarray(a1, 5), 4);

    int a2[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(longestSubarray(a2, 5), 5);

    int a3[] = {5};
    CHECK_EQ_INT(longestSubarray(a3, 1), 1);

    int a4[] = {3, 1, 2, 1};
    CHECK_EQ_INT(longestSubarray(a4, 4), 3);

    puts("3738. Longest Non-Decreasing Subarray After Replacing At Most One Element: OK");
    return 0;
}
