#include <stdbool.h>
#include "test_util.h"

int longestSubarray(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 1, 1, 1, 2, 3, 5, 1};
    CHECK_EQ_INT(longestSubarray(a, 8), 5);
    int b[] = {5, 2, 7, 9, 16};
    CHECK_EQ_INT(longestSubarray(b, 5), 5);
    int c[] = {1000000000, 1000000000, 1000000000};
    CHECK_EQ_INT(longestSubarray(c, 3), 2);
    int d[] = {1, 2, 4, 7};
    CHECK_EQ_INT(longestSubarray(d, 4), 2);
    int e[] = {1, 2, 3, 5, 8};
    CHECK_EQ_INT(longestSubarray(e, 5), 5);

    puts("3708. Longest Fibonacci Subarray: OK");
    return 0;
}
