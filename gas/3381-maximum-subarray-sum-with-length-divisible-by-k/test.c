#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long maxSubarraySum(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2};
    CHECK_EQ_INT(maxSubarraySum(a1, 2, 1), 3);

    int a2[] = {-1, -2, -3, -4, -5};
    CHECK_EQ_INT(maxSubarraySum(a2, 5, 4), -10);

    int a3[] = {-5, 1, 2, -3, 4};
    CHECK_EQ_INT(maxSubarraySum(a3, 5, 2), 4);

    int a4[] = {5, -1, 5};
    CHECK_EQ_INT(maxSubarraySum(a4, 3, 3), 9);

    int a5[] = {2, -2, 2, -2, 2};
    CHECK_EQ_INT(maxSubarraySum(a5, 5, 2), 0);

    int a6[] = {10, -10, 10, -10};
    CHECK_EQ_INT(maxSubarraySum(a6, 4, 3), 10);

    puts("3381. Maximum Subarray Sum With Length Divisible by K: OK");
    return 0;
}
