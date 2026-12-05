#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestAlternatingSubarray(int *nums, int numsSize, int threshold);

int main(void)
{
    int a1[] = {3, 2, 5, 4};
    CHECK_EQ_INT(longestAlternatingSubarray(a1, 4, 5), 3);

    int a2[] = {1, 2};
    CHECK_EQ_INT(longestAlternatingSubarray(a2, 2, 2), 1);

    int a3[] = {2, 3, 4, 5};
    CHECK_EQ_INT(longestAlternatingSubarray(a3, 4, 4), 3);

    int a4[] = {1};
    CHECK_EQ_INT(longestAlternatingSubarray(a4, 1, 1), 0);

    int a5[] = {2, 2};
    CHECK_EQ_INT(longestAlternatingSubarray(a5, 2, 3), 1);

    int a6[] = {4, 3, 6, 7, 8};
    CHECK_EQ_INT(longestAlternatingSubarray(a6, 5, 5), 2);

    int a7[] = {2, 3, 4, 5};
    CHECK_EQ_INT(longestAlternatingSubarray(a7, 4, 10), 4);

    puts("2760. Longest Even Odd Subarray With Threshold: OK");
    return 0;
}
