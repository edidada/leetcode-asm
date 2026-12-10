#include "test_util.h"

int longestSubsequence(int *arr, int arrSize, int difference);

int main(void)
{
    int a[4] = {1, 2, 3, 4};
    CHECK_EQ_INT(longestSubsequence(a, 4, 1), 4);

    int b[4] = {1, 3, 5, 7};
    CHECK_EQ_INT(longestSubsequence(b, 4, 1), 1);

    int c[9] = {1, 5, 7, 8, 5, 3, 4, 2, 1};
    CHECK_EQ_INT(longestSubsequence(c, 9, -2), 4);

    int d[4] = {3, 0, 3, 6};
    CHECK_EQ_INT(longestSubsequence(d, 4, 3), 3);
    puts("1218. Longest Arithmetic Subsequence of Given Difference: OK");
    return 0;
}