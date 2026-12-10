#include "test_util.h"

int longestSubarray(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 1, 0, 1};
    CHECK_EQ_INT(longestSubarray(a, 4), 3);
    int b[] = {0, 1, 1, 1, 0, 1, 1, 0, 1};
    CHECK_EQ_INT(longestSubarray(b, 9), 5);
    int c[] = {1, 1, 1};
    CHECK_EQ_INT(longestSubarray(c, 3), 2);
    int d[] = {0, 0, 0};
    CHECK_EQ_INT(longestSubarray(d, 3), 0);
    int e[] = {1, 0, 1, 1};
    CHECK_EQ_INT(longestSubarray(e, 4), 3);
    puts("1493. Longest Subarray of 1's After Deleting One Element: OK");
    return 0;
}
