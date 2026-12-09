#include <stdbool.h>
#include "test_util.h"

int longestSubsequence(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 3};
    CHECK_EQ_INT(longestSubsequence(a, 3), 2);

    int b[] = {2, 3, 4};
    CHECK_EQ_INT(longestSubsequence(b, 3), 3);

    int c[] = {0, 0};
    CHECK_EQ_INT(longestSubsequence(c, 2), 0);

    int d[] = {5};
    CHECK_EQ_INT(longestSubsequence(d, 1), 1);

    int e[] = {1, 1};
    CHECK_EQ_INT(longestSubsequence(e, 2), 1);

    puts("3702. Longest Subsequence With Non-Zero Bitwise XOR: OK");
    return 0;
}
