#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestMonotonicSubarray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 4, 3, 3, 2};
    CHECK_EQ_INT(longestMonotonicSubarray(a1, 5), 2);

    int a2[] = {3, 3, 3, 3};
    CHECK_EQ_INT(longestMonotonicSubarray(a2, 4), 1);

    int a3[] = {3, 2, 1};
    CHECK_EQ_INT(longestMonotonicSubarray(a3, 3), 3);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(longestMonotonicSubarray(a4, 5), 5);

    int a5[] = {1, 3, 5, 4, 2};
    CHECK_EQ_INT(longestMonotonicSubarray(a5, 5), 3);

    int a6[] = {7};
    CHECK_EQ_INT(longestMonotonicSubarray(a6, 1), 1);

    int a7[] = {1, 2, 2, 1};
    CHECK_EQ_INT(longestMonotonicSubarray(a7, 4), 2);

    puts("3105. Longest Strictly Increasing or Strictly Decreasing Subarray: OK");
    return 0;
}
