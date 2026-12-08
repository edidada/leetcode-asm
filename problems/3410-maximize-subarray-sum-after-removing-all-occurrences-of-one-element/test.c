#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long maxSubarraySum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(maxSubarraySum(a1, 3), 6);

    int a2[] = {-5, 1, 2, -3, 4};
    CHECK_EQ_INT(maxSubarraySum(a2, 5), 7);

    int a3[] = {-1, -2, -3, -4};
    CHECK_EQ_INT(maxSubarraySum(a3, 4), -1);

    int a4[] = {5, -1, 5, -1};
    CHECK_EQ_INT(maxSubarraySum(a4, 4), 10);

    int a5[] = {1, -1, 1, -1, 1};
    CHECK_EQ_INT(maxSubarraySum(a5, 5), 3);

    int a6[] = {-5, -5};
    CHECK_EQ_INT(maxSubarraySum(a6, 2), -5);

    int a7[] = {4, -1, 2, 1};
    CHECK_EQ_INT(maxSubarraySum(a7, 4), 7);

    int a8[] = {1000000000, 1000000000};
    CHECK_EQ_INT(maxSubarraySum(a8, 2), 2000000000LL);

    puts("3410. Maximize Subarray Sum After Removing All Occurrences of One Element: OK");
    return 0;
}
