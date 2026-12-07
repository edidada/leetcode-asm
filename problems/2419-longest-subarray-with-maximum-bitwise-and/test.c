#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestSubarray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 3, 2, 2};
    CHECK_EQ_INT(longestSubarray(a1, 6), 2);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(longestSubarray(a2, 4), 1);

    int a3[] = {3, 3, 3};
    CHECK_EQ_INT(longestSubarray(a3, 3), 3);

    int a4[] = {5};
    CHECK_EQ_INT(longestSubarray(a4, 1), 1);

    int a5[] = {1, 1, 2, 2, 2, 1, 1};
    CHECK_EQ_INT(longestSubarray(a5, 7), 3);

    puts("2419. Longest Subarray With Maximum Bitwise AND: OK");
    return 0;
}
